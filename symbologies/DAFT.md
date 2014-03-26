#summary Reference for DAFT

=DAFT=

An encoder for directly specifying the descender, ascender, full-height, tracker-bar succession for a custom 4 state barcode symbol.

===Data and Options===

  * The data field contains a sequence of the characters `D`, `A`, `F` or `T` to denote the descender, ascender, full-height and tracker bars of a custom 4 state symbol.

===Example===

{{{
0 0 moveto (FATDAFTDAD) () /daft /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/daft-1.png
