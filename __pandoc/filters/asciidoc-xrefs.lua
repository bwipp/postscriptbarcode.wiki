-- asciidoc-xrefs.lua
-- Converts #anchor links to asciidoc cross-references for asciidoctor-pdf.
-- Run after rewrite-links.lua which produces #anchor style links.
-- Pandoc's asciidoctor writer emits link:#anchor[text] which doesn't work
-- in asciidoctor-pdf. This filter emits <<anchor,text>> as raw asciidoc.
--
-- Asciidoctor generates section IDs by: lowercasing, replacing spaces and
-- hyphens with underscores, stripping non-word chars, prepending "_".
-- The pandoc-style anchors from rewrite-links.lua use lowercase with hyphens,
-- so we convert: "upc-a" -> "_upc_a" to match asciidoctor's auto-IDs.

local function to_asciidoctor_id(anchor)
  local id = anchor:lower():gsub("[- ]", "_"):gsub("[^%w_]", "")
  return "_" .. id
end

function Link(el)
  local anchor = el.target:match("^#(.+)$")
  if anchor then
    local text = pandoc.utils.stringify(el.content)
    local id = to_asciidoctor_id(anchor)
    return pandoc.RawInline("asciidoc", "<<" .. id .. "," .. text .. ">>")
  end
  return el
end
