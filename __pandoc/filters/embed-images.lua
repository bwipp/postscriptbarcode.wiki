-- embed-images.lua
-- Embeds SVG images as base64 data URIs for self-contained output.
-- Falls back to the original path if the file cannot be read.

local function read_file(path)
  local f = io.open(path, "rb")
  if not f then return nil end
  local data = f:read("*a")
  f:close()
  return data
end

-- Pure Lua base64 encoder
local b64chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function base64_encode(data)
  local out = {}
  for i = 1, #data, 3 do
    local a, b, c = data:byte(i, i + 2)
    b = b or 0
    c = c or 0
    local n = a * 65536 + b * 256 + c
    local remain = #data - i + 1
    out[#out + 1] = b64chars:sub(math.floor(n / 262144) % 64 + 1, math.floor(n / 262144) % 64 + 1)
    out[#out + 1] = b64chars:sub(math.floor(n / 4096) % 64 + 1, math.floor(n / 4096) % 64 + 1)
    out[#out + 1] = remain >= 2 and b64chars:sub(math.floor(n / 64) % 64 + 1, math.floor(n / 64) % 64 + 1) or "="
    out[#out + 1] = remain >= 3 and b64chars:sub(n % 64 + 1, n % 64 + 1) or "="
  end
  return table.concat(out)
end

function Image(el)
  local src = el.src
  if src:match("%.svg") then
    -- Prefer scaled version if it exists
    local scaled = src:gsub("%.svg$", ".svg.scaled.svg")
    local data = read_file(scaled) or read_file(src)
    if data then
      el.src = "data:image/svg+xml;base64," .. base64_encode(data)
    end
  elseif src:match("%.png$") then
    local data = read_file(src)
    if data then
      el.src = "data:image/png;base64," .. base64_encode(data)
    end
  end
  return el
end
