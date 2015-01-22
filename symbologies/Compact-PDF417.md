**Compact PDF417** is a shortened form of the [PDF417](PDF417) barcode that is used in applications where the space for the symbol is restricted.

Also known as: Truncated PDF417

Variants:

  * [PDF417](PDF417) is the more popular, larger variant.
  * [MicroPDF417](MicroPDF417) is a smaller variant of the PDF417 barcode.
  * [HIBC PDF417](HIBC-Symbols) is a variant of PDF417 that should be used when encoding HIBC formatted data.

Standards: ISO/IEC 15438, DD ENV 12925, AIM USS - PDF417.

Data and Options
----------------

  * The data field can contain any extended ASCII data.
  * When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
  * The **eclevel** option is used to specify the error correction level, from 1 to 5. The default is to choose a standard level of error correction that is determined by the encoded data length.
  * The **columns** option specifies the number of columns (or groups of bars) in the output symbol, from 1 to 30.
  * The **rows** option specifies the minimum number of rows in the symbol, from 3 to 90.
  * If **rows** is unspecified, the encoder will select a number that creates a symbol that is the minimum size to represent the given data.
  * The **rowmult** option is used to specify how tall each bar is, with respect to the minimum module width. The default is 3.
  * The **raw** option denotes that the data field is providing the input as a pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.

Examples
--------

```
0 0 moveto (PDF417) ()
/pdf417 /uk.co.terryburton.bwipp findresource exec
```

![](images/pdf417-1.png)

```
0 0 moveto (P^068F417) (parse columns=2 rows=15)
/pdf417 /uk.co.terryburton.bwipp findresource exec
```

![](images/pdf417-2.png)

```
0 0 moveto (A truncated PDF417) (columns=4 compact)
/pdf417 /uk.co.terryburton.bwipp findresource exec
```

![](images/pdf417-3.png)

```
0 0 moveto (Strong error correction) (columns=2 eclevel=5)
/pdf417 /uk.co.terryburton.bwipp findresource exec
```

![](images/pdf417-4.png)

```
0 0 moveto (^453^178^121^239) (raw columns=2)
/pdf417 /uk.co.terryburton.bwipp findresource exec
```

![](images/pdf417-5.png)

