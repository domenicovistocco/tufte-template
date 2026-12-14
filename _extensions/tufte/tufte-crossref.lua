-- tufte-crossref.lua (runs before Quarto's own filters)
-- Articles number tables with roman numerals (I, II), as in Tufte's books;
-- book projects number them by chapter (1.1, 1.2), as in the PDF.
if not quarto.doc.is_format("html") then
  return {}
end

return {
  {
    Meta = function(meta)
      if meta.book ~= nil and type(meta.book) == "table" then
        if meta.crossref == nil then meta.crossref = {} end
        meta.crossref["tbl-labels"] = "arabic"
        return meta
      end
    end,
  },
}
