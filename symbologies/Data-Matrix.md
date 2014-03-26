#summary Reference for Data Matrix

=Data Matrix=

The Data Matrix symbology is 2D matrix-style barcode that can encode full 256 character extended-ASCII.

Also known as: Data Matrix ECC 200.

Variants:

  * [Gs1DataMatrix GS1 DataMatrix] is a variant of Data Matrix that should be used when encoding data that is in [Gs1AiFormat GS1 Application Identifier standard format].
  * [Hibc HIBC Data Matrix] is a variant of Data Matrix that should be used when encoding HIBC formatted data.

Standards: ISO/IEC 16022, ANSI/AIM BC11 ISS.

===Data and Options===

  * The data field can contain any extended ASCII data.
  * When the *parse* option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
  * When the *parsefnc* option is specified, non-data function characters can be specified by `^FNC1`.
  * The *columns* and *rows* options are used to specify the size of the symbol, either square or rectangular, one of:
    * Square: _10x10_, _12x12_, _14x14_, _16x16_, _18x18_, _20x20_, _22x22_, _24x24_, _26x26_, _32x32_, _36x36_, _40x40_, _44x44_, _48x48_, _52x52_, _64x64_, _72x72_, _80x80_, _88x88_, _96x96_, _104x104_, _120x120_, _132x132_, _144x144_
    * Rectangular: _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_
  * If the *columns* and *rows* are unspecified, the encoder will default to creating a (non-rectangular) symbol that is the minimum size to represent the given data.
  * The *raw* option denotes that the data field is providing the input as a pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.
  * The *encoding* option specifies how the data is to be encoded.  Possible values are:
    * `encoding=ascii` - Extended ASCII data (default).
    * `encoding=c40` - Optimized encoding for upper-case alphanumeric data. Can also encode extended ASCII data but incurs extra codeword overhead.
    * `encoding=text` - Optimized encoding for lower-case alphanumeric data. Can also encode extended ASCII data but incurs extra codeword overhead.
    * `encoding=x12` - Optimized encoding restricted to upper-case alphanumeric data plus the characters \r `*` _>_ and _space_.
    * `encoding=raw` - Same as the *raw* option.
  * The *prefix* option allows adding a special codeword to the symbol prior to the data.  Possible values are:
    * `prefix=MAC5` - Prefixes the data with the _05 Macro_ codeword.
    * `prefix=MAC6` - Prefixes the data with the _06 Macro_ codeword.
    * `prefix=PROG` - Prefixes the data with the reader programming codeword.  May require `encoding=c40`, depending on the reader.
    * `prefix=FNC1` - Prefixes the data with the _FNC1_ codeword.

===Examples===

{{{
0 0 moveto (This is Data Matrix) () /datamatrix /uk.co.terryburton.bwipp findresource exec
}}}

{{{
0 0 moveto (This is ^068ata Matrix) (parse) /datamatrix /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/datamatrix-1.png

{{{
0 0 moveto (Fixed size) (rows=48 columns=48) /datamatrix /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/datamatrix-2.png

{{{
0 0 moveto (Rectangular) (rows=16 columns=48) /datamatrix /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/datamatrix-3.png

{{{
0 0 moveto (^098^099^100^142^164^186^101^102^103^104^105) (raw) /datamatrix /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/datamatrix-4.png