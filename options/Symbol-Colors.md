#summary Reference for options affecting symbol colors

=Symbol Color Options=

==barcolor==

==backgroundcolor==

==bordercolor==

==textcolor==

Color of the respective component, either as a hex `RRGGBB` value or a hex `CCMMYYKK` value.

*Examples*

Colorized Code 11 symbol using the RGB colour space:

{{{
0 0 moveto (0123456789) (includetext barcolor=AA0000 textcolor=008888 backgroundcolor=FFFF60 showborder bordercolor=0000FF textyoffset=-8) /code11 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optcolorrgb.png

Colorized Code 11 symbol using the CMYK colour space:

{{{
0 0 moveto (0123456789) (includetext barcolor=AA000000 textcolor=00888844 backgroundcolor=CCCC6000 showborder bordercolor=00FF0088) /code11 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optcolorcmyk.png