#summary Reference for options affecting symbol dimensions

=Symbol Dimension Options=

==height==

Height of longest bar, in inches.

*Example*

A ½ inch tall EAN-13:

{{{
0 0 moveto (977147396801) (includetext height=0.5) /ean13 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optheight.png

==width==

Stretch the symbol to precisely this width, in inches.

*Notes*

  * This parameter literally stretches the symbol and text to the desired width which will may distort the human readable text.
  * For information about resizing symbols read the article on [Resizing resizing symbols].

*Example*

A 2 inch wide Code 93 symbol:

{{{
0 0 moveto (TERRY) (width=2) /code93 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optwidth.png