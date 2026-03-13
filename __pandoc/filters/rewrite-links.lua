-- rewrite-links.lua
-- Converts wiki-style links to anchor links for concatenated output
--
-- Wiki links take the form "Page-Name" or "Page-Name#heading".
-- In the concatenated document each page's heading generates an
-- anchor derived from the heading text (not the filename).
-- When a fragment is present we use just the fragment since the
-- sub-heading anchor is already globally unique.

local heading_cache = {}

-- Wiki index pages that are not included in the concatenated document;
-- their headings do not generate anchors in the output so must not be
-- used for anchor resolution.  The fallback (lowercased page name) is
-- correct for these since the pandoc section files use matching titles.
local skip_files = {
  ["Symbologies-Reference"] = true,
  ["Options-Reference"] = true,
}

-- Read the heading from a wiki page's .md file and convert to a
-- pandoc-style anchor: lowercase, spaces to hyphens, strip non-alnum.
local function heading_anchor(page)
  if heading_cache[page] then return heading_cache[page] end
  if not skip_files[page] then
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
