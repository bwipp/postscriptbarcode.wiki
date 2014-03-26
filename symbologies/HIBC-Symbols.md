#summary Reference for HIBC Barcodes

=HIBC Barcodes=

The HIBC barcodes use a number of general symbologies as carrier symbols for data structured according to the LIC and PAS structured data definitions.

Variants:

  * [#HIBC_Code_39 HIBC Code 39] is a variant of [Code39 Code 39].
  * [#HIBC_Code_128 HIBC Code 128] is a variant of [Code128 Code 128].
  * [#HIBC_PDF417 HIBC PDF417] is a variant of [Pdf417 PDF417].
  * [#HIBC_MicroPDF417 HIBC MicroPDF417] is a variant of [MicroPdf417 MicroPDF417].
  * [#HIBC_QR_Code HIBC QR Code] is a variant of [QrCode QR Code].
  * [#HIBC_Data_Matrix HIBC Data Matrix] is a variant of [DataMatrix Data Matrix].
  * [#HIBC_Codablock_F HIBC Codablock F] is a variant of [CodablockF Codablock F].

===Data and Options===

  * The data should be pre-encoded to describe the intended barcode content.
  * The HIBC _+_ character is prefixed automatically.
  * The mandatory HIBC check character is automatically appended to the input.

===HIBC Code 39===

{{{
0 0 moveto (A123BJC5D6E71) (includetext) /hibccode39 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibccode39-1.png

===HIBC Code 128===

{{{
0 0 moveto (A123BJC5D6E71) (includetext) /hibccode128 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibccode128-1.png

===HIBC PDF417===

{{{
0 0 moveto (A123BJC5D6E71) () /hibcpdf417 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibcpdf417-1.png

===HIBC MicroPDF417===

{{{
0 0 moveto (A123BJC5D6E71) () /hibcmicropdf417 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibcmicropdf417-1.png

===HIBC QR Code===

{{{
0 0 moveto (A123BJC5D6E71) () /hibcqrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibcqrcode-1.png

===HIBC Data Matrix===

{{{
0 0 moveto (A123BJC5D6E71) () /hibcdatamatrix /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibcdatamatrix-1.png

===HIBC Codablock F===

{{{
0 0 moveto (A123BJC5D6E71) () /hibccodablockf /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/hibccodablockf-1.png