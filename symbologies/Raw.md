#summary Reference for Raw

=Raw=

An encoder for directly specifying the space/bar succession of a custom barcode symbol.

===Data and Options===

  * The data field contains an alternating sequence of widths (1 to 9) for the bars and spaces of a custom symbol.

===Example===

{{{
0 0 moveto (331132131313411122131311333213114131131221323) (height=0.5) /raw /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/raw-1.png
