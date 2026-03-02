-- rewrite-links.lua
-- Converts wiki-style links to anchor links for concatenated output
--
-- Wiki links take the form "Page-Name" or "Page-Name#heading".
-- In the concatenated document each page's H1 heading generates an
-- anchor matching its lowercased filename, and sub-headings generate
-- their own anchors. When a fragment is present we use just the
-- fragment since the sub-heading anchor is already globally unique.

function Link(el)
  local url = el.target
  if url:match("^#") or url:match("^https?:") then
    return el
  end
  local page, fragment = url:match("^([^#]+)#(.+)$")
  if fragment then
    el.target = "#" .. fragment:lower()
  else
    el.target = "#" .. url:lower()
  end
  return el
end
