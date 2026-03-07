-- scale-images.lua
-- Doubles the native render size of SVG images by modifying
-- width/height within the SVG XML while preserving the viewBox.
-- This ensures vector-quality rendering at the larger size.

local SCALE = 1.5

function Image(el)
  local src = el.src
  if not src:match("%.svg$") then return el end

  local f = io.open(src, "r")
  if not f then return el end
  local svg = f:read("*a")
  f:close()

  -- Double width and height attributes in the <svg> tag
  svg = svg:gsub('(<svg[^>]*) width="(%d+)"', function(pre, w)
    return pre .. ' width="' .. tostring(tonumber(w) * SCALE) .. '"'
  end, 1)
  svg = svg:gsub('(<svg[^>]*) height="(%d+)"', function(pre, h)
    return pre .. ' height="' .. tostring(tonumber(h) * SCALE) .. '"'
  end, 1)

  -- Write modified SVG to a temp file for pandoc --self-contained to embed
  local tmp = src .. ".scaled.svg"
  local out = io.open(tmp, "w")
  if not out then return el end
  out:write(svg)
  out:close()

  el.src = tmp
  return el
end
