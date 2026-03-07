-- scribus-links.lua
-- Rewrites wiki-style links for the Scribus split-document build.
--
-- The Scribus help ships symbologies and options as separate HTML files.
-- This filter (used instead of rewrite-links.lua) ensures that:
--   1. Same-document links become #fragment anchors
--   2. Cross-document links include the target filename
--   3. Links to content omitted from the Scribus build are removed
--      (the link text is preserved as plain text)
--
-- Page classification is determined by probing the filesystem for
-- options/<page>.md and symbologies/<page>.md.
--
-- Pass -M scribus-target=symbologies or -M scribus-target=options to
-- indicate which output file is being built.

local FILE_FOR = {
  symbologies = "bwipp-symbologies.html",
  options     = "bwipp-options.html",
}

local target_type  -- "symbologies" or "options"

function Meta(meta)
  target_type = pandoc.utils.stringify(meta["scribus-target"] or "")
end

local classify_cache = {}

-- Classify a wiki page name as "symbologies", "options", or nil (omitted)
local function classify(page)
  if classify_cache[page] ~= nil then
    return classify_cache[page]
  end
  local result = false  -- false means omitted (nil can't be cached)
  for _, dir in ipairs({"options", "symbologies"}) do
    local f = io.open(dir .. "/" .. page .. ".md", "r")
    if f then
      f:close()
      result = dir
      break
    end
  end
  classify_cache[page] = result
  return result
end

function Link(el)
  local url = el.target
  -- Leave existing anchors and external URLs alone
  if url:match("^#") or url:match("^https?:") then
    return el
  end

  local page, fragment = url:match("^([^#]+)#(.+)$")
  if not page then
    page = url
    fragment = nil
  end

  local page_type = classify(page)

  -- Link to omitted content: remove link, keep text
  if not page_type then
    return el.content
  end

  if page_type == target_type then
    -- Same document: use fragment anchor
    if fragment then
      el.target = "#" .. fragment:lower()
    else
      el.target = "#" .. page:lower()
    end
  else
    -- Cross-document: prefix with target filename
    local file = FILE_FOR[page_type]
    if fragment then
      el.target = file .. "#" .. fragment:lower()
    else
      el.target = file
    end
  end
  return el
end

-- Ensure Meta runs before Link
return {{Meta = Meta}, {Link = Link}}
