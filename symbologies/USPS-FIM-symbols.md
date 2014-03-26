#summary Reference for USPS FIM symbols

=USPS FIM symbols=

This encoder is used to generate static predefined barcode symbols.

===Data and Options===

  * The data field accepts one of the following values:
    * `fima` - US Postal Service FIM-A symbol
    * `fimb` - US Postal Service FIM-B symbol
    * `fimc` - US Postal Service FIM-C symbol
    * `fimd` - US Postal Service FIM-D symbol

===Examples===

A USPS FIM A symbol:

{{{
0 0 moveto (fima) () /symbol /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/fima-1.png

A USPS FIM B symbol:

{{{
0 0 moveto (fimb) () /symbol /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/fimb-1.png

A USPS FIM C symbol:

{{{
0 0 moveto (fimc) () /symbol /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/fimc-1.png

A USPS FIM D symbol:

{{{
0 0 moveto (fimd) () /symbol /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/fimd-1.png
