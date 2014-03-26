#summary Reference for QR Code

=QR Code=

The QR Code symbology is a 2D matrix-style barcode symbology that can encode full 256 character extended-ASCII.

Also known as: Quick Response Code.

Variants:

  * Micro QR Code is a small QR Code that is used in applications that require a small symbol space.
  * [Hibc HIBC QR Code] is a variant of QR Code that should be used when encoding HIBC formatted data.

Standards: ISO/IEC 18004, ITS - QR Code.

===Data and Options===

  * The data field can contain any extended ASCII data.
  * When the *parse* option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
  * The *eclevel* option is used to specify the error correction level:
    * `eclevel=L` - Low (default for _micro_ format symbols)
    * `eclevel=M` - Medium (default for _full_ format symbols)
    * `eclevel=Q` - Quality
    * `eclevel=H` - High
  * The _eclevel_ will be opportunistically raised beyond the specified level when this does not result in an increased symbol size.
  * The *encoding* option is used to specify a desired encoding for the input data which can sometimes result in a more optimal symbol size:
    * `encoding=alphanumeric` - Alphanumeric data
    * `encoding=numeric` - Numeric data
    * `encoding=byte` - Byte based encoding
    * `encoding=kanji` - Kanji characters based on Shift JIS
    * `encoding=raw` - Equivalent to the *raw* option
    * If left unspecified the optimal available encoding will be chosen for the given data in the following order of preference: _numeric_, _alphanumeric_, _kanji_, _byte_.
  * The *version* option is used to specify the size of the symbol, 1 to 40 for full format symbols or `version=M1`, `version=M2`, `version=M3` or `version=M4` for _micro_ format symbols.
  * If unspecified, the encoder will select the version of the symbol that is the minimum size to represent the given data at the selected error correction level.
  * The *format* option is used to select between `format=full` and `format=micro` symbol types. By default, _full_ format symbols will be generated.
  * The *raw* option denotes that the data field is providing the input as a pre-encoded bitstream (excluding the terminator bits) suitable for direct low-level encoding.

===Examples===

{{{
0 0 moveto (QR Code) () /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (QR ^067ode) (parse) /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/qrcode-1.png

{{{
0 0 moveto (QR CODE 1234) (version=10 eclevel=Q) /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/qrcode-2.png

{{{
0 0 moveto (01234567) (format=micro) /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/qrcode-5.png

{{{
0 0 moveto (000100000010000000001100010101100110000110000) (raw) /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/qrcode-3.png

{{{
0 0 moveto (0010000000000110001010110011010100110111000010100111010100101) (format=micro raw) /qrcode /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/qrcode-4.png
