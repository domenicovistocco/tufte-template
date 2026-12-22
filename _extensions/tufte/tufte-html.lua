-- tufte-html.lua
-- Translates the Typst-oriented markup of the tufte template into
-- Quarto HTML constructs, so the same .qmd renders in both formats.
--
--   [text]{.note}                         -> numbered sidenote (margin)
--   [text]{.note arguments="numbered: false"} -> unnumbered margin note
--   ::: {.note} ... :::                   -> block in the margin column
--   ::: {.wideblock} ... :::              -> block spanning body + margin
--
-- It also builds the running header / footer (shorttitle, document-number,
-- footer-content, distribution, draft) and maps mainfont / sansfont /
-- codefont / fontsize to CSS variables.

if not quarto.doc.is_format("html") then
  return {}
end

local note_counter = 0

local function is_unnumbered(el)
  local args = el.attributes["arguments"]
  if args == nil then return false end
  return args:gsub("%s", ""):match("numbered:false") ~= nil
end

local function strip_attrs(el)
  el.attributes["arguments"] = nil
  el.attributes["spread"] = nil
end

-- ---------------------------------------------------------------- spans
local function Span(el)
  if not el.classes:includes("note") then return nil end
  if is_unnumbered(el) then
    -- Quarto renders inline spans with class .aside in the margin
    return pandoc.Span(el.content, pandoc.Attr("", { "aside", "tufte-note", "tufte-note-unnumbered" }))
  end
  -- numbered note: superscript in the text + matching numbered note in the
  -- margin. Like the Typst `notecounter`, this counter is independent of
  -- ordinary ^[footnotes].
  note_counter = note_counter + 1
  local n = tostring(note_counter)
  local ref = pandoc.RawInline("html",
    '<sup class="tufte-note-ref" id="tufte-noteref-' .. n .. '">' .. n .. '</sup>')
  local body = pandoc.List({ pandoc.RawInline("html", '<sup class="tufte-note-num">' .. n .. '</sup>&#8239;') })
  body:extend(el.content)
  return { ref, pandoc.Span(body, pandoc.Attr("tufte-note-" .. n, { "aside", "tufte-note" })) }
end

-- ----------------------------------------------------------------- divs
-- A div with a class of its own (a box, a frame) that holds a margin note
-- is marked .tufte-boxed: tufte.css keeps it in the text column, where
-- Quarto would make it a full-width grid, and tufte-boxed.js places its
-- notes in the margin. Quarto's own divs are left alone.
local has_boxed = false
local quarto_div = { "^callout", "^column%-", "^cell", "^panel%-", "^quarto%-",
  "^tufte%-", "^layout", "^content%-", "^csl%-", "^sourceCode$", "^hidden$",
  "^aside$", "^no%-row%-height$", "^figure", "^references$", "^tabset" }

local function own_class(el)
  if #el.classes == 0 then return false end
  local id = el.identifier or ""
  if id:match("^fig%-") or id:match("^tbl%-") or id:match("^lst%-") then return false end
  for _, c in ipairs(el.classes) do
    for _, pat in ipairs(quarto_div) do
      if c:match(pat) then return false end
    end
  end
  return true
end

local function holds_note(el)
  local found = false
  pandoc.walk_block(pandoc.Div(el.content), {
    Span = function(s)
      if s.classes:includes("tufte-note") or s.classes:includes("aside")
        or s.classes:includes("column-margin") then found = true end
    end,
    Div = function(d)
      if d.classes:includes("column-margin") or d.classes:includes("aside") then found = true end
    end,
  })
  return found
end

local function Div(el)
  if el.classes:includes("wideblock") then
    el.classes = el.classes:filter(function(c) return c ~= "wideblock" end)
    el.classes:insert("column-page-right")
    el.classes:insert("tufte-wideblock")
    strip_attrs(el)
    return el
  end
  if el.classes:includes("note") then
    el.classes = el.classes:filter(function(c) return c ~= "note" end)
    el.classes:insert("column-margin")
    el.classes:insert("tufte-note-block")
    strip_attrs(el)
    return el
  end
  if own_class(el) and holds_note(el) then
    el.classes:insert("tufte-boxed")
    has_boxed = true
    return el
  end
  return nil
end

-- ----------------------------------------------------------------- meta
-- Fixed strings, chosen by `lang` (same table as typst-template.typ)
local strings = {
  en = { draft = "Draft document", watermark = "DRAFT",
         distribution = "Distribution limited to", references = "References",
         chapter = "Chapter", appendix = "Appendix" },
  it = { draft = "Documento in bozza", watermark = "BOZZA",
         distribution = "Distribuzione riservata a", references = "Bibliografia",
         chapter = "Capitolo", appendix = "Appendice" },
}
local function term(meta, key)
  local lang = meta.lang and pandoc.utils.stringify(meta.lang) or "en"
  local code = lang:lower():match("^(%a+)") or "en"
  return (strings[code] or strings.en)[key]
end

local function str(v)
  if v == nil then return nil end
  local s = pandoc.utils.stringify(v)
  if s == "" then return nil end
  return s
end

-- footer-content / distribution are written as Typst code for the PDF
-- (e.g. "[Internal use]" or '"staff"'): drop the Typst brackets/quotes
local function typst_text(v)
  local s = str(v)
  if s == nil then return nil end
  s = s:gsub("^%s*%[(.*)%]%s*$", "%1"):gsub('^%s*"(.*)"%s*$', "%1")
  return s
end

local function font_list(v)
  if v == nil then return nil end
  local items = {}
  if pandoc.utils.type(v) == "List" then
    for _, f in ipairs(v) do items[#items + 1] = '"' .. pandoc.utils.stringify(f) .. '"' end
  else
    items[1] = '"' .. pandoc.utils.stringify(v) .. '"'
  end
  if #items == 0 then return nil end
  return table.concat(items, ", ")
end

-- Quarto book projects: each chapter is a separate page. (A single file
-- with `book: true` is one page, and keeps the article layout in HTML.)
local function is_book(meta)
  return meta.book ~= nil and type(meta.book) == "table"
end

local function is_book_index()
  local f = quarto.doc.input_file or ""
  return f:match("index%.qmd$") ~= nil or f:match("index%.md$") ~= nil
end

local function Meta(meta)
  if is_book(meta) then
    -- date and authors only on the first page of the book
    if not is_book_index() then
      meta.date = nil
      meta.author = nil
      meta.authors = nil
      meta["by-author"] = nil
      meta.abstract = nil
    end
    -- the sidebar lists the chapters, and under the open chapter its sections:
    -- tufte-sidebar.js moves them there from the page's table of contents,
    -- which stays hidden; chapter titles as in the PDF ("Chapter 1" above an
    -- italic title)
    quarto.doc.include_text("in-header", "<style>body.tufte-book nav#TOC{display:none}</style>")
    local js = io.open(quarto.utils.resolve_path("tufte-sidebar.js"), "r")
    if js ~= nil then
      quarto.doc.include_text("after-body", "<script>\n" .. js:read("a") .. "</script>")
      js:close()
    end
    quarto.doc.include_text("after-body", [[
<script>
document.body.classList.add("tufte-book");
]] .. (is_book_index() and 'document.body.classList.add("tufte-book-index");' or "") .. [[
document.querySelectorAll("h1.title").forEach(function (h) {
  var n = h.querySelector(".chapter-number");
  if (n) {
    var num = n.textContent.trim();
    n.textContent = (/^[0-9]+$/.test(num) ? "]] .. term(meta, "chapter") .. [[ " : "]] .. term(meta, "appendix") .. [[ ") + num;
    var next = n.nextSibling;
    if (next && next.nodeType === 3) next.textContent = "";
  } else {
    // appendices: Quarto writes "Appendix A — Title" as plain text
    var m = h.textContent.trim().match(/^(.+ [A-Z]) \u2014 (.+)$/);
    if (m) {
      h.innerHTML = "";
      var label = document.createElement("span");
      label.className = "chapter-number";
      label.textContent = m[1];
      h.appendChild(label);
      h.appendChild(document.createTextNode(m[2]));
    }
  }
});
</script>]])
  end
  -- fonts / size -> CSS custom properties (fall back to the CSS defaults)
  local vars = {}
  local serif = font_list(meta.mainfont)
  local sans = font_list(meta.sansfont)
  local mono = font_list(meta.codefont)
  if serif then vars[#vars + 1] = "--tufte-serif: " .. serif .. ", var(--tufte-serif-fallback);" end
  if sans then vars[#vars + 1] = "--tufte-sans: " .. sans .. ", var(--tufte-sans-fallback);" end
  if mono then vars[#vars + 1] = "--tufte-mono: " .. mono .. ", var(--tufte-mono-fallback);" end
  local fs = str(meta.fontsize)
  if fs then vars[#vars + 1] = "--tufte-fontsize: " .. fs .. ";" end
  if #vars > 0 then
    quarto.doc.include_text("in-header",
      "<style>:root{" .. table.concat(vars, " ") .. "}</style>")
  end
  return meta
end

local function scan(blocks)
  local has_refs, has_cites = false, false
  pandoc.walk_block(pandoc.Div(blocks), {
    Div = function(d) if d.identifier == "refs" then has_refs = true end end,
    Cite = function(c)
      -- @fig-x, @tbl-x, @eq-x, @sec-x... are cross-references, not citations
      for _, cit in ipairs(c.citations) do
        if not cit.id:match("^%a+%-") or not ({ fig=1, tbl=1, eq=1, sec=1, lst=1,
            thm=1, lem=1, cor=1, prp=1, cnj=1, def=1, exm=1, exr=1, sol=1,
            rem=1, nte=1, tip=1, wrn=1, imp=1, cau=1 })[cit.id:match("^(%a+)%-")] then
          has_cites = true
        end
      end
    end,
  })
  return has_refs, has_cites
end

local function Pandoc(doc)
  local meta = doc.meta

  -- "References" section at the end, as biblio.typ does for the PDF
  -- (with citation-location: margin Quarto drops the list; the entries are
  -- copied into this placeholder by a small script when the page loads)
  local has_refs, has_cites = scan(doc.blocks)
  if meta.bibliography ~= nil and has_cites and not has_refs then
    local title = str(meta["reference-section-title"]) or term(meta, "references")
    doc.blocks:insert(pandoc.Header(1, title, pandoc.Attr("references", { "unnumbered" })))
    doc.blocks:insert(pandoc.RawBlock("html",
      '<div id="tufte-bibliography" class="tufte-references csl-bib-body" role="list"></div>'))
    quarto.doc.include_text("after-body", [[
<script>
document.addEventListener("DOMContentLoaded", function () {
  var target = document.getElementById("tufte-bibliography");
  if (!target) return;
  var seen = {}, items = [];
  document.querySelectorAll(".csl-entry").forEach(function (e) {
    if (!e.id || seen[e.id] || target.contains(e)) return;
    seen[e.id] = true;
    var c = e.cloneNode(true);
    c.id = "bib-" + e.id;
    items.push(c);
  });
  items.sort(function (a, b) { return a.textContent.localeCompare(b.textContent); });
  items.forEach(function (c) { target.appendChild(c); });
});
</script>]])
  end

  -- running header (equivalent of the Typst page header); books already
  -- show their title in the sidebar
  local short = str(meta.shorttitle) or str(meta.title)
  local docnum = str(meta["document-number"])
  local publisher = str(meta.publisher)
  local header = '<div class="tufte-running-header column-page-right">'
  header = header .. '<span class="tufte-docnum">' .. (docnum or "") .. '</span>'
  header = header .. '<span class="tufte-shorttitle">' .. (short or "")
  if publisher then header = header .. '<br>' .. publisher end
  header = header .. '</span></div>'
  if not is_book(meta) then
    quarto.doc.include_text("before-body", header)
  end

  -- footer (equivalent of the Typst page footer)
  local parts = {}
  local fc = meta["footer-content"]
  if fc ~= nil then
    if pandoc.utils.type(fc) == "List" then
      parts[#parts + 1] = typst_text(fc[1])
    else
      parts[#parts + 1] = typst_text(fc)
    end
  end
  local draft = meta.draft == true or str(meta.draft) == "true"
  if draft then
    parts[#parts + 1] = term(meta, "draft") .. (str(meta.date) and (", " .. str(meta.date)) or "") .. "."
  end
  local dist = typst_text(meta.distribution)
  if dist then parts[#parts + 1] = term(meta, "distribution") .. " " .. dist .. "." end
  if #parts > 0 then
    doc.blocks:insert(pandoc.RawBlock("html",
      '<footer class="tufte-footer">' .. table.concat(parts, "<br>") .. '</footer>'))
  end
  -- code-width: wide and code-size, as in the PDF (tufte-widecode.css/.js)
  if str(meta["code-width"]) == "wide" then
    local css = io.open(quarto.utils.resolve_path("tufte-widecode.css"), "r")
    if css ~= nil then
      quarto.doc.include_text("in-header", "<style>\n" .. css:read("a") .. "</style>")
      css:close()
    end
    -- code-wide-blocks: other blocks (CSS selectors) that take the same
    -- width, such as the question boxes of a quiz package
    local blocks = {}
    local cwb = meta["code-wide-blocks"]
    if cwb ~= nil then
      local list = pandoc.utils.type(cwb) == "List" and cwb or { cwb }
      for _, v in ipairs(list) do
        local sel = pandoc.utils.stringify(v):gsub("[{}<>;\\\"]", "")
        if sel:match("%S") then table.insert(blocks, sel) end
      end
    end
    local sels = table.concat(blocks, ", ")
    if #blocks > 0 then
      quarto.doc.include_text("in-header", "<style>\n@media screen and (min-width: 992px) {\n" ..
        "  #quarto-document-content :is(" .. sels .. ") {\n" ..
        "    width: max(100%, var(--tufte-code-wide, 34rem));\n    max-width: none;\n" ..
        "    box-sizing: border-box;\n  }\n}\n</style>")
    end
    local js = io.open(quarto.utils.resolve_path("tufte-widecode.js"), "r")
    if js ~= nil then
      quarto.doc.include_text("after-body", "<script>\nwindow.tufteCodeWideBlocks = " ..
        quarto.json.encode(blocks) .. ";\n" .. js:read("a") .. "</script>")
      js:close()
    end
  end
  local size = str(meta["code-size"])
  if size then
    quarto.doc.include_text("in-header", "<style>#quarto-document-content pre, " ..
      "#quarto-document-content div.sourceCode, #quarto-document-content pre.sourceCode " ..
      "{ font-size: " .. size .. "; }</style>")
  end
  if has_boxed then
    local js = io.open(quarto.utils.resolve_path("tufte-boxed.js"), "r")
    if js ~= nil then
      quarto.doc.include_text("after-body", "<script>\n" .. js:read("a") .. "</script>")
      js:close()
    end
  end
  if draft then
    quarto.doc.include_text("after-body",
      '<div class="tufte-draft-watermark" aria-hidden="true">' .. term(meta, "watermark") .. '</div>')
  end
  return doc
end

return {
  { Meta = Meta },
  { Span = Span, Div = Div },
  { Pandoc = Pandoc },
}
