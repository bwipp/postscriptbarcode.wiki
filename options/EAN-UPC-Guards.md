#summary Reference for options affecting EAN/UPC whitespace guards

=EAN/UPC Whitespace Guards=

==guardwhitespace==

==guardwidth==

==guardheight==

Display whitespace guards of the specified width and height, in points.

*Note*

  * Usually the encoder specific default value of guardwidth and guardheight are sufficient.

*Example*

ISBN-13 with tiny whitespace guard:

{{{
0 0 moveto (978-1-873671-00) (includetext guardwhitespace guardwidth=3 guardheight=3) /isbn /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optguardsize.png

==guardleftpos==

==guardrightpos==

==guardleftypos==

==guardrightypos==

Amount of whitespace to guard to left and right of the symbol and vertical position of the guard symbols, in points.

*Note*

  * The encoder specific default value of each of these parameters is normally sufficient.

*Example*

EAN-8 with very mangled whitespace guards:

{{{
0 0 moveto (01335583) (includetext guardwhitespace guardleftpos=14 guardrightpos=7 guardleftypos=15 guardrightypos=4) /ean8 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optguardpos.png