#summary Reference for ISSN

=ISSN=

An ISSN barcode is an [Ean13 EAN-13] with prefix _977_ used to identify periodicals.

Also known as: International Standard Serial Number.

Standards: ISO 3297, ISO/IEC 15420, BS EN 797, GS1 General Specifications.

===Data and Options===

  * The data should contain the 7 or 8 digits ISSN separated by a dash characters _-_, followed by a two digit sequence variant, optionally followed by two or five digits if a [Ean2 two digit add-on] or [Ean5 five digit add-on] is required for the issue number.
  * If the last digit of the ISSN data is not given then the ISSN checkdigit is calculated automatically.
  * The *includetext* option should normally be supplied.
  * The *guardwhitespace* option enables the display of whitespace guard marks.
  * The following options are also relevant to this barcode symbology:
    * *issntextfont*: Font name for text above symbol
    * *issntextsize*: Font size for the text above symbol, in points
    * *issntextxoffset*: Horizontal position of ISSN text, in points
    * *issntextyoffset*: Vertical position of ISSN text, in points

A sequence variant is a two digit number that usually starts at zero and is incremented whenever the recommended retail price is amended, where applicable.

===Example ISSN===

Identical symbols, input provided with and without an ISSN check digit and having sequence number _00_:

{{{
0 0 moveto (0317-8471 00) (includetext guardwhitespace) /issn /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (0317-847 00) (includetext guardwhitespace) /issn /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/issn-1.png

An ISSN with sequence number _03_ and a [Ean2 2 digit add-on] representing issue number _17_:

{{{
0 0 moveto (0317-8471 03 17) (includetext guardwhitespace) /issn /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (0317-847 03 17) (includetext guardwhitespace) /issn /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/issn-2.png