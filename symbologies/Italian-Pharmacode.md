#summary Reference for Italian Pharmacode

=Italian Pharmacode=

Italian Pharmacode is a discrete, fixed length, self-checking barcode symbology used for pharmaceutical products in Italy.

Also known as: Code 32, IMH, Radix 32. 

===Data and Options===

  * The data field must contain either eight or nine digits from the code. The leading _A_ which is provided in some applications must be omitted.
  * The mandatory check digit is calculated automatically and any use provided check digit is discarded

===Examples===

Identical symbols, input provided with and without a check digit:

{{{
0 0 moveto (012345676) (includetext) /code32 /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (01234567) (includetext) /code32 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/code32-1.png