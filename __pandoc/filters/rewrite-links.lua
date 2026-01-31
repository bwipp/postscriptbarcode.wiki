-- rewrite-links.lua
-- Converts wiki-style links to lowercase anchor links

function Link(el)
  local url = el.target
  if not (url:match("^#") or url:match("^https?:")) then
    el.target = "#" .. url:lower()
  end
  return el
end
