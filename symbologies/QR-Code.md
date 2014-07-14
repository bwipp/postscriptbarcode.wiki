The **QR Code** symbology is a 2D matrix-style barcode symbology that can encode full 256 character extended-ASCII.

Also known as: Quick Response Code.

Variants:

  * Micro QR Code is a small QR Code that is used in applications that require a small symbol space.
  * [GS1 QR Code](GS1-QR-Code) is a variant of Data Matrix that should be used when encoding data that is in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
  * [HIBC QR Code](HIBC-Symbols) is a variant of QR Code that should be used when encoding HIBC formatted data.

Standards: ISO/IEC 18004, ITS - QR Code, AIM ISS - QR Code.

Data and Options
----------------

  * The data field can contain any extended ASCII data.
  * When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
  * The **eclevel** option is used to specify the error correction level:
    * `eclevel=L` - Low (default for _micro_ format symbols)
    * `eclevel=M` - Medium (default for _full_ format symbols)
    * `eclevel=Q` - Quality
    * `eclevel=H` - High
  * The **version** option is used to specify the size of the symbol, 1 to 40 for full format symbols or `version=M1`, `version=M2`, `version=M3` or `version=M4` for _micro_ format symbols.
  * If unspecified, the encoder will select the version of the symbol that is the minimum size to represent the given data at the selected error correction level.
  * The **format** option is used to select between `format=full` and `format=micro` symbol types. Alternatively, `format=any` will select the optimal symbol format for the given data. By default, _full_ format symbols will be generated.

Examples
--------

```
0 0 moveto (QR Code) ()
/qrcode /uk.co.terryburton.bwipp findresource exec
```

```
0 0 moveto (QR ^067ode) (parse)
/qrcode /uk.co.terryburton.bwipp findresource exec
```

![](images/qrcode-1.png)

```
0 0 moveto (QR CODE 1234) (version=10 eclevel=Q)
/qrcode /uk.co.terryburton.bwipp findresource exec
```

![](images/qrcode-2.png)

```
0 0 moveto (01234567) (format=micro)
/qrcode /uk.co.terryburton.bwipp findresource exec
```

![](images/qrcode-5.png)

```
0 0 moveto (000100000010000000001100010101100110000110000) (raw)
/qrcode /uk.co.terryburton.bwipp findresource exec
```

![](images/qrcode-3.png)

```
0 0 moveto (0010000000000110001010110011010100110111000010100111010100101)
(format=micro raw)
/qrcode /uk.co.terryburton.bwipp findresource exec
```

![](images/qrcode-4.png)
