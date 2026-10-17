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
-- Pass -M scribus-target=symbologies, -M scribus-target=options,
-- -M scribus-target=gs1ai or -M scribus-target=hibc to indicate which output
-- file is being built.

local FILE_FOR = {
  symbologies = "bwipp-symbologies.html",
  options     = "bwipp-options.html",
  gs1ai       = "bwipp-gs1ai.html",
  hibc        = "bwipp-hibc.html",
}

-- Pages that live in the symbologies/ directory but belong to a different
-- target type.
local OVERRIDE = {
  ["GS1-Application-Identifier-Standard-Format"] = "gs1ai",
  ["HIBC-Data-Structures"]                       = "hibc",
}

local target_type  -- "symbologies", "options", "gs1ai" or "hibc"

function Meta(meta)
  target_type = pandoc.utils.stringify(meta["scribus-target"] or "")
end

local page_cache = {}  -- page -> {type, anchor}

-- Classify a wiki page and read its heading anchor.
-- Returns (type, anchor) where type is "symbologies", "options", or nil.
local function lookup(page)
  if page_cache[page] then
    return page_cache[page][1], page_cache[page][2]
  end
  for _, dir in ipairs({"options", "symbologies"}) do
    local f = io.open(dir .. "/" .. page .. ".md", "r")
    if f then
      local line = f:read("*l") or ""
      f:close()
      local text = line:gsub("^#+ ", "")
      local anchor = text:lower():gsub(" ", "-"):gsub("[^%w%-_.]", "")
      local ptype = OVERRIDE[page] or dir
      page_cache[page] = {ptype, anchor}
      return ptype, anchor
    end
  end
  page_cache[page] = {nil, nil}
  return nil, nil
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

  local page_type, anchor = lookup(page)

  -- Link to omitted content: remove link, keep text
  if not page_type then
    return el.content
  end

  if page_type == target_type then
    -- Same document: use fragment anchor
    if fragment then
      el.target = "#" .. fragment:lower()
    else
      el.target = "#" .. anchor
    end
  else
    -- Cross-document: prefix with target filename
    local file = FILE_FOR[page_type]
    if fragment then
      el.target = file .. "#" .. fragment:lower()
    else
      el.target = file .. "#" .. anchor
    end
  end
  return el
end

-- Ensure Meta runs before Link
return {{Meta = Meta}, {Link = Link}}
