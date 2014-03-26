#summary Reference for Royal Mail

=Royal Mail=

The Royal Mail 4 State Customer Code (RM4SCC) is a barcode symbology used by the British Postal Service to encode the postcode and delivery point identifier on letter mail.

Also known as: RM4SCC, CBC.

===Data and Options===

  * The data may contain any of the following characters from the postcode and DPID:
    * Capital letters A-Z
    * Digits 0-9
  * The maditory checksum digit is calculated automatically and must not be included in the data field

===Example===

{{{
0 0 moveto (LE28HS9Z) (includetext) /royalmail /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/rm4scc-1.png
