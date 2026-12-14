-- tufte-book.lua
-- Parts and appendices of Quarto book projects rendered with tufte-typst
-- (Quarto >= 1.9). Modelled on Quarto's orange-book extension.

-- book projects in Typst need Quarto >= 1.9
if quarto.utils.file_metadata_filter == nil or quarto.doc.file_metadata == nil then
  return {}
end

local function book_file()
  if not quarto.doc.is_format("typst") then return nil end
  local state = quarto.doc.file_metadata()
  if state == nil or state.file == nil then return nil end
  return state.file
end

local appendices_started = false

local header_filter = {
  Header = function(el)
    if el.level ~= 1 then return nil end
    local file = book_file()
    if file == nil or file.bookItemType == nil then return nil end

    if file.bookItemType == "part" then
      return pandoc.RawBlock("typst",
        "#tufte-part[" .. pandoc.utils.stringify(el.content) .. "]")
    end

    if file.bookItemType == "appendix" and not appendices_started then
      appendices_started = true
      local language = quarto.doc.language
      local title = (language and language["section-title-appendices"]) or "Appendices"
      local blocks = {
        pandoc.RawBlock("typst", "#tufte-appendices-part[" .. title .. "]"),
        pandoc.RawBlock("typst", "#show: tufte-appendices"),
      }
      -- Quarto adds an unnumbered "Appendices" divider heading: replace it
      if not el.classes:includes("unnumbered") then
        table.insert(blocks, el)
      end
      return blocks
    end
    return nil
  end,
}

return quarto.utils.combineFilters({
  quarto.utils.file_metadata_filter(),
  header_filter,
})
