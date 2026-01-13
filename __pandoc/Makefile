# Barcode Writer in Pure PostScript
# https://bwipp.terryburton.co.uk
#
# Copyright (c) 2004-2026 Terry Burton
#
# $Id$

# make -f __pandoc/Makefile

PANDOC_DIR = __pandoc

PANDOC_TEMPLATE_LATEX            = $(PANDOC_DIR)/templates/template.latex
PANDOC_TEMPLATE_PSTBARCODE_LATEX = $(PANDOC_DIR)/templates/template-pst-barcode.latex
PANDOC_TEMPLATE_SCRIBUS_HTML     = $(PANDOC_DIR)/templates/template-scribus.html
PANDOC_TEMPLATE_HTML             = $(PANDOC_DIR)/templates/template.html

INTRO_FILE_LATEX = $(PANDOC_DIR)/__introduction.latex
INTRO_FILE_HTML  = $(PANDOC_DIR)/__introduction.html

#PANDOC_VERSION := $(shell [ "`pandoc -v | head -1 | cut -f2 -d'.'`" -lt "16" ] && echo ".pre1.16" )
PANDOC_VERSION :=

PANDOC_FILTER_LINKS   := $(PANDOC_DIR)/__rewritewikilinks$(PANDOC_VERSION).hs
PANDOC_FILTER_IMAGES  := $(PANDOC_DIR)/__rewritepngtoeps$(PANDOC_VERSION).hs
PANDOC_FILTER_SHIELDS := $(PANDOC_DIR)/__rewriteshieldstonull$(PANDOC_VERSION).hs

define REF_FILES
  $(PANDOC_DIR)/__symbology-reference.md \
  __pandoc/__symbology-pos.md \
  symbologies/EAN-13.md \
  symbologies/EAN-8.md \
  symbologies/UPC-A.md \
  symbologies/UPC-E.md \
  symbologies/ISBN.md \
  symbologies/ISMN.md \
  symbologies/ISSN.md \
  __pandoc/__symbology-2d.md \
  symbologies/Aztec-Code.md \
  symbologies/Compact-Aztec-Code.md \
  symbologies/Aztec-Runes.md \
  symbologies/Data-Matrix.md \
  symbologies/Data-Matrix-Rectangular.md \
  symbologies/Data-Matrix-Rectangular-Extension.md \
  symbologies/Han-Xin-Code.md \
  symbologies/MicroPDF417.md \
  symbologies/PDF417.md \
  symbologies/Compact-PDF417.md \
  symbologies/QR-Code.md \
  symbologies/Micro-QR-Code.md \
  symbologies/Rectangular-Micro-QR-Code.md \
  symbologies/Swiss-QR-Code.md \
  symbologies/JAB-Code.md \
  __pandoc/__symbology-1d.md \
  symbologies/Code-128.md \
  symbologies/Code-39.md \
  symbologies/Code-39-Extended.md \
  symbologies/Code-93.md \
  symbologies/Code-93-Extended.md \
  symbologies/Interleaved-2-of-5.md \
  __pandoc/__symbology-supplychain.md \
  symbologies/EAN-14.md \
  symbologies/ITF-14.md \
  symbologies/SSCC-18.md \
  symbologies/GS1-DataMatrix.md \
  symbologies/GS1-QR-Code.md \
  symbologies/GS1-Digital-Link-Data-Matrix.md \
  symbologies/GS1-Digital-Link-QR-Code.md \
  symbologies/GS1-128.md \
  symbologies/GS1-DotCode.md \
  __pandoc/__symbology-gs1db.md \
  symbologies/GS1-DataBar-Omnidirectional.md \
  symbologies/GS1-DataBar-Stacked-Omnidirectional.md \
  symbologies/GS1-DataBar-Expanded.md \
  symbologies/GS1-DataBar-Expanded-Stacked.md \
  symbologies/GS1-DataBar-Truncated.md \
  symbologies/GS1-DataBar-Stacked.md \
  symbologies/GS1-DataBar-Limited.md \
  symbologies/GS1-North-American-Coupon-Code.md \
  __pandoc/__symbology-postal.md \
  symbologies/Australia-Post.md \
  symbologies/Deutsche-Post-Identcode.md \
  symbologies/Deutsche-Post-Leitcode.md \
  symbologies/Japan-Post.md \
  symbologies/MaxiCode.md \
  symbologies/Royal-Mail.md \
  symbologies/Mailmark.md \
  symbologies/Royal-TNT-Post.md \
  symbologies/USPS-Intelligent-Mail.md \
  symbologies/USPS-POSTNET.md \
  symbologies/USPS-PLANET.md \
  symbologies/USPS-FIM-symbols.md \
  __pandoc/__symbology-pharma.md \
  symbologies/Italian-Pharmacode.md \
  symbologies/Pharmacode.md \
  symbologies/Two-track-Pharmacode.md \
  symbologies/PZN.md \
  symbologies/HIBC-Symbols.md \
  __pandoc/__symbology-lessused.md \
  symbologies/BC412.md \
  symbologies/Channel-Code.md \
  symbologies/Codabar.md \
  symbologies/Codablock-F.md \
  symbologies/Code-11.md \
  symbologies/Code-16K.md \
  symbologies/Code-25.md \
  symbologies/DotCode.md \
  symbologies/Ultracode.md \
  symbologies/IATA-2-of-5.md \
  symbologies/Matrix-2-of-5.md \
  symbologies/Datalogic-2-of-5.md \
  symbologies/COOP-2-of-5.md \
  symbologies/Code-49.md \
  symbologies/Code-One.md \
  symbologies/MSI-Plessey.md \
  symbologies/Marks-Spencer.md \
  symbologies/Plessey.md \
  symbologies/PosiCode.md \
  symbologies/Telepen.md \
  symbologies/Telepen-Numeric.md \
  symbologies/GS1-Composite-Symbols.md \
  __pandoc/__symbology-rawtype.md \
  symbologies/DAFT.md \
  symbologies/Flattermarken.md \
  symbologies/Raw.md \
  __pandoc/__symbology-partial.md \
  symbologies/EAN-2.md \
  symbologies/EAN-5.md \
  symbologies/GS1-Application-Identifier-Standard-Format.md \
  \
  $(PANDOC_DIR)/__options-reference.md \
  options/Check-Digits.md \
  options/Input-Processing.md \
  options/Symbol-Dimensions.md \
  options/Element-Properties.md \
  options/Text-Properties.md \
  options/Text-Positioning.md \
  options/Border-Properties.md \
  options/Symbol-Colors.md \
  options/EAN-UPC-Add-ons.md \
  options/EAN-UPC-Guards.md
endef

define MD_FILES
  ../README.md \
  kb/Quick-Guide.md \
  ../src/README.monolithic \
  ../src/README.resource \
  \
  $(REF_FILES) \
  \
  $(PANDOC_DIR)/__knowledge-base.md \
  kb/FAQs.md \
  kb/Resizing-Symbols.md \
  kb/Named-Colors.md \
  kb/Developing-a-Frontend-to-BWIPP.md \
  \
  ../THANKS.md \
  ../cited-by.md
endef

PNG_IMAGES = $(wildcard images/*.png)
EPS_IMAGES = $(wildcard images/*.eps)

PDF_DOCS  = $(PANDOC_DIR)/barcodewriter.pdf
HTML_DOCS = $(PANDOC_DIR)/barcodewriter.html

PSTBARCODE_REF = $(PANDOC_DIR)/pst-barcode-doc.tex
SCRIBUS_REF    = $(PANDOC_DIR)/scribus.html

TMP_PDFS = $(wildcard images/*-eps-converted-to.pdf)

cleanlist += $(PDF_DOCS) $(HTML_DOCS) $(TMP_PDFS)

#------------------------------------------------------------

.PHONY : all clean

all: $(PDF_DOCS) $(HTML_DOCS)

clean:
	$(RM) $(cleanlist)

$(PDF_DOCS): $(MD_FILES) $(EPS_IMAGES) $(PANDOC_TEMPLATE_LATEX) $(INTRO_FILE_LATEX)
	pandoc \
  -f gfm -t latex \
  --data-dir=$(PANDOC_DIR) --template $(notdir $(PANDOC_TEMPLATE_LATEX)) \
  -F $(PANDOC_FILTER_LINKS) \
  -F $(PANDOC_FILTER_IMAGES) \
  -F $(PANDOC_FILTER_SHIELDS) \
  -M title="Barcode Writer in Pure PostScript" \
  -M author="https://bwipp.terryburton.co.uk" \
  -V geometry:a4paper,margin=2cm \
  -B $(INTRO_FILE_LATEX) \
  --toc --toc-depth=3 \
  --top-level-division=chapter \
  -o $@ \
  $(MD_FILES)

$(HTML_DOCS): $(MD_FILES) $(PNG_IMAGES) $(PANDOC_TEMPLATE_HTML) $(INTRO_FILE_HTML)
	pandoc \
  -f gfm -t html \
  --data-dir=$(PANDOC_DIR) --template $(notdir $(PANDOC_TEMPLATE_HTML)) \
  -F $(PANDOC_FILTER_LINKS) \
  -F $(PANDOC_FILTER_SHIELDS) \
  -M title="Barcode Writer in Pure PostScript" \
  -B $(INTRO_FILE_HTML) \
  --toc --toc-depth=3 \
  --self-contained \
  -o $@ \
  $(MD_FILES)

$(PSTBARCODE_REF): $(REF_FILES) $(EPS_IMAGES) $(PANDOC_TEMPLATE_PSTBARCODE_LATEX)
	pandoc \
  -f gfm -t latex \
  --data-dir=$(PANDOC_DIR) --template $(notdir $(PANDOC_TEMPLATE_PSTBARCODE_LATEX)) \
  -F $(PANDOC_FILTER_LINKS) \
  -F $(PANDOC_FILTER_IMAGES) \
  -F $(PANDOC_FILTER_SHIELDS) \
  -o $@ \
  $(REF_FILES)

$(SCRIBUS_REF): $(REF_FILES) $(PNG_IMAGES) $(PANDOC_TEMPLATE_SCRIBUS_HTML)
	pandoc \
  -f gfm -t html \
  --data-dir=$(PANDOC_DIR) --template $(notdir $(PANDOC_TEMPLATE_SCRIBUS_HTML)) \
  -F $(PANDOC_FILTER_LINKS) \
  -F $(PANDOC_FILTER_SHIELDS) \
  --self-contained \
  -o $@ \
  $(REF_FILES)

