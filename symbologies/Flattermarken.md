#summary Reference for Flattermarken

=Flattermarken=

Flattermarken are identification marks used in book production that facilitate the proper arrangement of bound sections by a book binder.

===Data and Options===

  * The data field can holding any sequence of digits corresponds to a 9 module width with the following meaning:
    * `1-9`: a single mark exists in the corresponding module position
    * `0`: unmarked sequence of modules
  * The *inkspread* option can be used to adjust the width of the bars.
  * If greater fidelity is required then the raw barcode symbology should be used instead. 

===Example===

{{{
0 0 moveto (1304) (inkspread=-1) /flattermarken /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/flattermarken-1.png
