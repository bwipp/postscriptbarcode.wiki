#summary Reference for Interleaved 2 of 5

=Interleaved 2 of 5=

Interleaved 2 of 5 is a high density numeric barcode symbology.

Also known as: ITF, Code 2 of 5 Interleaved, USD-1, USS-Interleaved 2 of 5.

Variants:

  * [Itf14 ITF-14] is a variant of Interleaved 2 of 5 that should be used when encoding a 14 digit GTIN.

Standards: ISO/IEC 16390, ANSI/AIM BC2-1995 USS, BS EN 801.

===Data and Options===

  * The data can consist of any number of digits.
  * The *includecheck* option calculates the check digit.
  * The *includecheckintext* option makes the calculated checksum appear in the human readable text.
  * If the length of the symbol including the possible check digit would be odd then the data is prefixed by _0_.

===Examples===

{{{
0 0 moveto (0123456789) () /interleaved2of5 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/itf-1.png

{{{
0 0 moveto (2401234567) (includecheck includetext includecheckintext) /interleaved2of5 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/itf-2.png
