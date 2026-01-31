-- rewrite-images.lua
-- Rewrites image extensions: .svg -> .pdf for LaTeX output

function Image(el)
  el.src = el.src:gsub("%.svg$", ".pdf")
  return el
end
