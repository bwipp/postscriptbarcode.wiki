#summary Reference for ITF-14

=ITF-14=

ITF-14 is an implementation of the [Interleaved2Of5 Interleaved 2 of 5] barcode symbology that is typically used to encode a GTIN-14, GTIN-13 or GTIN-12.

Also known as: UPC Shipping Container Symbol, SCS, UPC Case Code.

Standards: ISO/IEC 16390, ANSI/AIM BC2-1995 USS, BS EN 801, GS1 General Specifications.

===Data and Options===

  * The data consists of either 13 or 14 digits.
  * If 13 digits are supplied then the check digit is calculated automatically. Otherwise the provided check digit must be correct.

===Examples===

Identical symbols, input provided with and without a check digit:

{{{
0 0 moveto (04601234567893) (includetext) /itf14 /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (0460123456789) (includetext) /itf14 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/itf-14-1.png