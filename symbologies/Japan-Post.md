#summary Reference for Japan Post

=Japan Post=

The Japan Post 4 state barcode symbology is used by the Japan Post service to encode the delivery point identifier on letter mail.

===Data and Options===

  * The data may contain any of the following characters:
    * Capital letters `A-Z`
    * Digits `0-9`
    * Hyphen `-`

===Example===

{{{
0 0 moveto (6540123789-A-K-Z) () /japanpost /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/japanpost-1.png
