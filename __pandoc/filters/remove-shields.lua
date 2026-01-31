-- remove-shields.lua
-- Removes shields.io badge images

function Link(el)
  if #el.content == 1 and el.content[1].t == "Image" then
    local img = el.content[1]
    if img.src:match("^https://img%.shields%.io/") or img.src:match("badge%.svg") then
      return {}
    end
  end
  return el
end
