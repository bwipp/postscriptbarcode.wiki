-- rewrite-links.lua
-- Converts wiki-style links to anchor links for concatenated output
--
-- Wiki links take the form "Page-Name" or "Page-Name#heading".
-- In the concatenated document each page's heading generates an
-- anchor derived from the heading text (not the filename).
-- When a fragment is present we use just the fragment since the
-- sub-heading anchor is already globally unique.

local heading_cache = {}

-- Read the heading from a wiki page's .md file and convert to a
-- pandoc-style anchor: lowercase, spaces to hyphens, strip non-alnum.
local function heading_anchor(page)
  if heading_cache[page] then return heading_cache[page] end
  for _, dir in ipairs({"symbologies", "options", "kb"}) do
    local f = io.open(dir .. "/" .. page .. ".md", "r")
    if f then
      local line = f:read("*l") or ""
      f:close()
      local text = line:gsub("^#+ ", "")
      local anchor = text:lower():gsub(" ", "-"):gsub("[^%w%-_.]", "")
      heading_cache[page] = anchor
      return anchor
    end
  end
  -- Fallback to lowercased page name
  local anchor = page:lower()
  heading_cache[page] = anchor
  return anchor
end

function Link(el)
  local url = el.target
  if url:match("^#") or url:match("^https?:") then
    return el
  end
  local page, fragment = url:match("^([^#]+)#(.+)$")
  if fragment then
    el.target = "#" .. fragment:lower()
  else
    el.target = "#" .. heading_anchor(url)
  end
  return el
end
