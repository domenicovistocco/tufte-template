-- Wide code in the PDF (Typst only).
--
-- With `code-width: wide` every code block, source and output alike, spans
-- the text column and the margin, through `tufte-widecode` (typst-template.typ).
-- Code stays in the text column inside callouts, margin notes, blocks that
-- are already wide and figures. With `code-width: text` (the default) the
-- filter does nothing.

if not quarto.doc.is_format("typst") then return {} end

-- classes of the divs whose code is left alone
local keep = {
  "note", "column-margin", "aside", "wideblock", "tufte-widecode",
  "column-page", "column-page-left", "column-page-right",
  "column-screen", "column-screen-inset", "column-screen-left",
  "column-screen-right", "column-screen-inset-left", "column-screen-inset-right",
  "column-body-outset", "column-body-outset-left", "column-body-outset-right",
  "column-page-inset", "column-page-inset-left", "column-page-inset-right",
}

local function left_alone(div)
  for _, c in ipairs(div.classes) do
    if c:match("^callout") then return true end
    for _, k in ipairs(keep) do
      if c == k then return true end
    end
  end
  -- figures, tables and listings with a caption keep their layout
  local id = div.identifier or ""
  return id:match("^fig%-") or id:match("^tbl%-") or id:match("^lst%-")
end

local function is_wide(meta)
  local w = meta["code-width"]
  return w ~= nil and pandoc.utils.stringify(w) == "wide"
end

local wide = false

-- Typst blocks opened and closed by raw lines ("#note(...)[" ... "]"), as
-- written by other filters: code inside a note or a wide block keeps its place.
local function opens(raw)
  if raw.format ~= "typst" then return nil end
  local t = raw.text:gsub("%s+$", "")
  if t:sub(1, 1) == "#" and t:sub(-1) == "[" then
    return t:match("^#note") or t:match("^#margin%-note") or t:match("^#wideblock")
      or t:match("^#tufte%-widecode") or false
  end
  return nil
end

local function closes(raw)
  return raw.format == "typst" and raw.text:gsub("%s+", "") == "]"
end

local function wrap(blocks)
  local out, stack, inside = pandoc.Blocks({}), {}, 0
  for _, b in ipairs(blocks) do
    if b.t == "RawBlock" and opens(b) ~= nil then
      local keep = opens(b) and true or false
      table.insert(stack, keep)
      if keep then inside = inside + 1 end
      out:insert(b)
    elseif b.t == "RawBlock" and closes(b) and #stack > 0 then
      if table.remove(stack) then inside = inside - 1 end
      out:insert(b)
    elseif b.t == "CodeBlock" and inside == 0 then
      out:extend({
        pandoc.RawBlock("typst", "#tufte-widecode["),
        b,
        pandoc.RawBlock("typst", "]"),
      })
    else
      out:insert(b)
    end
  end
  return out
end

return {
  {
    Meta = function(meta) wide = is_wide(meta) end,
  },
  {
    traverse = "topdown",
    Div = function(div)
      if not wide then return nil end
      if left_alone(div) then return div, false end
    end,
    -- Quarto's own blocks: callouts and captioned figures, tables, listings
    Callout = function(el) return el, false end,
    FloatRefTarget = function(el) return el, false end,
    Figure = function(fig) return fig, false end,
    Table = function(tbl) return tbl, false end,
    Blocks = function(blocks)
      if not wide then return nil end
      return wrap(blocks)
    end,
  },
}
