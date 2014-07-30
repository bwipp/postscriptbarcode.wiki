The **Data Matrix** symbology is 2D matrix-style barcode that can encode full 256 character extended-ASCII.

Also known as: Data Matrix ECC 200.

Variants:

  * [GS1 DataMatrix](GS1-DataMatrix) is a variant of Data Matrix that should be used when encoding data that is in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
  * [HIBC Data Matrix](HIBC-Symbols) is a variant of Data Matrix that should be used when encoding HIBC formatted data.

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix.


Data and Options
----------------

  * The data field can contain any extended ASCII data.
  * When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
  * When the **parsefnc** option is specified, non-data function characters can be specified by `^FNC1`, `^PROG`, `^MAC5`, `^MAC6`.
  * The **columns** and **rows** options are used to specify the size of the symbol, either square or rectangular, one of:
    * Square: _10x10_, _12x12_, _14x14_, _16x16_, _18x18_, _20x20_, _22x22_, _24x24_, _26x26_, _32x32_, _36x36_, _40x40_, _44x44_, _48x48_, _52x52_, _64x64_, _72x72_, _80x80_, _88x88_, _96x96_, _104x104_, _120x120_, _132x132_, _144x144_
    * Rectangular: _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_
  * If the **columns** and **rows** are unspecified, the encoder will default to creating a (non-rectangular) symbol that is the minimum size to represent the given data.


Examples
--------

```
0 0 moveto (This is Data Matrix) ()
/datamatrix /uk.co.terryburton.bwipp findresource exec
```

```
0 0 moveto (This is ^068ata Matrix) (parse)
/datamatrix /uk.co.terryburton.bwipp findresource exec
```

![](images/datamatrix-1.png)

```
0 0 moveto (Fixed size) (rows=48 columns=48)
/datamatrix /uk.co.terryburton.bwipp findresource exec
```

![](images/datamatrix-2.png)

```
0 0 moveto (Rectangular) (rows=16 columns=48)
/datamatrix /uk.co.terryburton.bwipp findresource exec
```

![](images/datamatrix-3.png)

```
0 0 moveto (^098^099^100^142^164^186^101^102^103^104^105) (raw)
/datamatrix /uk.co.terryburton.bwipp findresource exec
```

![](images/datamatrix-4.png)