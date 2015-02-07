UPC-A
-----

The **UPC-A** barcode symbology is used for identification of retail goods at point of sale inside of the US. It usually carries a GTIN-12.

Also known as: UPC, UCC-12, Universal Product Code.

Variants:

  * UPC-A+2 is an extension of UPC-A that includes a [two-digit add-on](EAN-2).
  * UPC-A+5 is an extension of UPC-A that includes a [five-digit add-on](EAN-5).
  * [UPC-E](UPC-E) is a barcode symbology derived from UPC-A that is designed for small packaging.
  * [UPC-A Composite](GS1-Composite-Symbols) is a variant of UPC-A that should be used when a CC-A or CC-B [GS1 composite](GS1-Composite-Symbols) 2D component is required.

Standards: ISO/IEC 15420, BS EN 797, GS1 General Specifications.

### Data and Options

  * The data field for a UPC-A may contain eleven or twelve digits, optionally followed by a space then two or five digits if an [EAN-2](EAN-2) or [EAN-5](EAN-5) add-on is required.
  * Alternatively, the data field may contain seven or eight digits of a [UPC-E](UPC-E) to produce the equivalent UPC-A symbol.
  * If eleven digits of primary data are supplied then the check digit is calculated automatically. Otherwise the provided check digit must be correct.
  * The **includetext** option should normally be supplied.

### Examples

Identical symbols, input provided with and without a check digit:

```
0 0 moveto (788581014974) (includetext)
/upca /uk.co.terryburton.bwipp findresource exec
```

```
0 0 moveto (78858101497) (includetext)
/upca /uk.co.terryburton.bwipp findresource exec
```

![](images/upca-1.png)

A symbol that includes a [five-digit add-on](EAN-5):

```
0 0 moveto (788581014974 54499) (includetext guardwhitespace)
/upca /uk.co.terryburton.bwipp findresource exec
```

![](images/upca-2.png)

