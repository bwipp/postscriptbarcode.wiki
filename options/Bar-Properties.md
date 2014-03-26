#summary Reference for options affecting the properties of bars

=Bar Properties=

==inkspread==

Amount by which to reduce the bar widths to compensate for *inkspread*, in points.

*Notes*

  * Negative values will increase the bar width.

*Example*

Code 39 for a printer with very runny ink:

{{{
0 0 moveto (TEZ) (inkspread=0.6) /code39 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optinkspread.png