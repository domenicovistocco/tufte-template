-- to-gfm.lua
-- Used only to build the Markdown version of the guide (GUIDE.md / GUIDA.md)
-- that GitHub displays. It is not part of the extension.
--   [text]{.note}        -> footnote
--   ::: {.note} :::      -> its content, in a quote block
--   ::: {.wideblock} ::: -> its content
if not quarto.doc.is_format("gfm") then return {} end

return {
  {
    Span = function(el)
      if el.classes:includes("note") then
        return pandoc.Note({ pandoc.Plain(el.content) })
      end
    end,
    Div = function(el)
      if el.classes:includes("wideblock") then
        return el.content
      end
      if el.classes:includes("note") then
        return pandoc.BlockQuote(el.content)
      end
    end,
  },
}
