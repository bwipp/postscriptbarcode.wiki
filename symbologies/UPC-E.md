#summary Reference for UPC-E

=UPC-E=

UPC-E is a compacted form of the [UpcA UPC-A] barcode symbology that usually carries a GTIN-12 with a number system of _0_ or _1_ that is suitable for zero compression.

Variants:

  * UPC-E0 is a UPC-E with a number system of _0_.
  * UPC-E1 is a UPC-E with a number system of _1_.
  * UPC-E+2 is an extension of UPC-E that includes a [Ean2 two digit add-on].
  * UPC-E+5 is an extension of UPC-E that includes a [Ean5 five digit add-on].
  * [UpcA UPC-A] is a longer variant of UPC-E.
  * [Gs1Composite UPC-E Composite] is a variant of UPC-E that should be used when a CC-A or CC-B [Gs1Composite GS1 Composite] 2D component is required.

Standards: ISO/IEC 15420, BS EN 797, GS1 General Specifications.

===Data and Options===

  * The data field takes either 7 or 8 digits, optionally followed by a space then two or five digits if an [Ean2 EAN-2] or [Ean5 EAN-5] add-on is required.
  * If 7 digits of primary data are supplied then the 8^th^ checkdigit is calculated automatically. Otherwise the provided checkdigit must be correct.
  * The *includetext* option should normally be supplied.

===Examples===

Identical symbols, input provided with and without a check digit:

{{{
0 0 moveto (01234565) (includetext) /upce /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (0123456) (includetext) /upce /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/upce-1.png

A truncated symbol:

{{{
0 0 moveto (01234565) (includetext height=0.5) /upce /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/upce-2.png
