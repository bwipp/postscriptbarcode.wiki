#summary Reference for EAN-5

=EAN-5=

EAN-5 is the five digit add-on code that accompanies an [Ean13 EAN] or [UpcA UPC] type barcode symbol such as an [Isbn ISBN].

Also known as: Five-Digit Add-On, Five-Digit Supplement. 

===Data and Options===

  * The data field must contain 5 digits.
  * The *includetext* option should normally be supplied.

===Example===

{{{
0 0 moveto (90200) (includetext guardwhitespace) /ean5 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/ean5-1.png
