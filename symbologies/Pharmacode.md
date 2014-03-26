#summary Reference for Pharmacode

=Pharmacode=

Pharmacode is a binary barcode symbology that is used by the Pharmaceutical industry.

Also known as: Pharmaceutical Binary Code.

Variants:

  * [Pharmacode2 Two-track Pharmacode] is a variant of the Pharmacode barcode.

===Data and Options===

  * The data field must contain a number between `3` and `131070` inclusive.
  * The *nwidth*, *wwidth* and *swidth* options can be used to specify a custom width (in points) for the narrow bars, wide bars and inter-bar spaces respectively.

===Example===

{{{
0 0 moveto (117480) () /pharmacode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/pharmacode-1.png