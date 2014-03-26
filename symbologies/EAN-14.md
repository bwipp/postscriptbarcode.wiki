#summary Reference for EAN-14

=EAN-14=

EAN-14 is an implementation of the [Ean128 GS1-128] barcode symbology with _AI (01)_ that is typically used to encode a GTIN-14.

Also known as: UCC-14.

Standards: ISO/IEC 15417, ANSI/AIM BC4-1999 ISS, BS EN 799, GS1 General Specifications.

===Data and Options===

  * The data field input is provided in [Gs1AiFormat GS1 Application Identifier standard format] and must be a solitary _AI (01)_ with 13 or 14 digits of a GTIN, i.e. `(01)...`.
  * The mandatory check digit is calculated automatically and any user provided check digit is discarded.

===Examples===

Identical symbols, input provided with and without a check digit:

{{{
0 0 moveto ((01)04601234567893) (includetext) /ean14 /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto ((01)0460123456789) (includetext) /ean14 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/ean14-1.png
