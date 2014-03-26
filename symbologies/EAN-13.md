#summary Reference for EAN-13

=EAN-13=

EAN-13 is an extension of the [UpcA UPC-A] barcode symbology that usually carries a GTIN-13. It was designed by the International Article Numbering Association in 1976 for identification of retail goods at point of sale outside of the US.

Also known as: EAN, UCC-13, European Article Number, International Article Number, JAN, JAN-13.

Variants:

  * EAN-13+2 is an extension of EAN-13 that includes a [Ean2 two digit add-on].
  * EAN-13+5 is an extension of EAN-13 that includes a [Ean5 five digit add-on].
  * EAN-99 is a special form of EAN-13 starting with `99` that is used as an in-store coupon.
  * [Ean8 EAN-8] is a barcode symbology derived from EAN-13 that is designed for small packaging.
  * [Isbn ISBN] is a variant of EAN-13 used to identify books.
  * [Ismn ISMN] is a variant of EAN-13 used to identify printed music.
  * [Issn ISSN] is a variant of EAN-13 used to identify periodicals.
  * [Gs1Composite EAN-13 Composite] is a variant of EAN-13 that should be used when a CC-A or CC-B [Gs1Composite GS1 composite] 2D component is required.

Standards: ISO/IEC 15420, BS EN 797, GS1 General Specifications.

===Data and Options===

  * The data field for a EAN-13 may contain 12 or 13 digits, optionally followed by a space then two or five digits if an [Ean2 EAN-2] or [Ean5 EAN-5] add-on is required.
  * If 12 digits of primary data are supplied the the 13th checkdigit is calculated automatically. Otherwise the provided checkdigit must be correct.
  * The *includetext* option should normally be supplied.
  * The *guardwhitespace* option enables the display of whitespace guard marks.

===Examples===

Identical symbols, input provided with and without a check digit:

{{{
0 0 moveto (9771473968012) (includetext guardwhitespace) /ean13 /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (977147396801) (includetext guardwhitespace) /ean13 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/ean13-1.png

A symbol that includes a [Ean5 five digit add-on]:

{{{
0 0 moveto (9771473968012 54499) (includetext guardwhitespace) /ean13 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/ean13-2.png