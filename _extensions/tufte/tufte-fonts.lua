-- tufte-fonts.lua
-- Quarto merges the font lists of _extension.yml (mainfont, sansfont,
-- codefont) with those of the document by appending the document's fonts
-- at the end, so a font chosen in the document would be used only when
-- none of the extension's fonts is installed. This filter puts the
-- document's fonts first and keeps the extension's lists as fallbacks.
-- The lists are read from _extension.yml, which stays their only source.

if not quarto.doc.is_format("typst") then
  return {}
end

local FONT_KEYS = { "mainfont", "sansfont", "codefont" }

-- the typst format options of _extension.yml, parsed as YAML metadata
local function extension_defaults()
  local path = quarto.utils.resolve_path("_extension.yml")
  local file = io.open(path, "r")
  if file == nil then return nil end
  local text = file:read("a")
  file:close()
  local ok, doc = pcall(pandoc.read, "---\n" .. text .. "\n---\n", "markdown")
  if not ok then return nil end
  local contributes = doc.meta.contributes
  if contributes == nil or contributes.formats == nil then return nil end
  return contributes.formats.typst
end

local function as_strings(value)
  local out = {}
  if value == nil then return out end
  if pandoc.utils.type(value) == "List" then
    for _, item in ipairs(value) do
      table.insert(out, pandoc.utils.stringify(item))
    end
  else
    table.insert(out, pandoc.utils.stringify(value))
  end
  return out
end

return {
  {
    Meta = function(meta)
      local defaults = extension_defaults()
      if defaults == nil then return nil end
      local changed = false
      for _, key in ipairs(FONT_KEYS) do
        local ext = as_strings(defaults[key])
        local merged = as_strings(meta[key])
        local is_ext = {}
        for _, font in ipairs(ext) do is_ext[font] = true end
        local own, fallback = {}, {}
        for _, font in ipairs(merged) do
          if is_ext[font] then
            table.insert(fallback, font)
          else
            table.insert(own, font)
          end
        end
        if #own > 0 then
          local list = pandoc.List()
          for _, font in ipairs(own) do list:insert(pandoc.MetaString(font)) end
          for _, font in ipairs(fallback) do list:insert(pandoc.MetaString(font)) end
          meta[key] = list
          changed = true
        end
      end
      if changed then return meta end
    end,
  },
}
