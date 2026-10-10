### UPC-A

The **UPC-A** barcode symbology is used for identification of retail goods at point of sale inside of the US. It usually carries a GTIN-12.

A UPC-A has the same bars as an [EAN-13](EAN-13) whose first digit is 0. EAN-13 encodes its additional leading digit by mirroring some of the symbol characters in the left half, and for a leading 0 none are mirrored. Scanners therefore transmit a UPC-A as an EAN-13: thirteen digits after the symbology identifier `]E0`, being the GTIN-12 preceded by 0. Where a GTIN must fill a fixed fourteen-digit field, GS1 zero-fills it on the left; a GTIN-12's own leading zeros are part of its company prefix, so they must be kept.

Also known as: UPC, Universal Product Code.

Misnomers: UCC-12.

Uses:

* Retail products scanned at point of sale, chiefly in the US and Canada.
* In-store items, such as weighed goods with price-embedded labels from a scale, using restricted circulation numbers (beginning 2 or 4).

Variants:

* UPC-A+2 is an extension of UPC-A that includes a [two-digit add-on](EAN-2).
* UPC-A+5 is an extension of UPC-A that includes a [five-digit add-on](EAN-5).
* [UPC-E](UPC-E) is a barcode symbology derived from UPC-A that is designed for small packaging.
* [UPC-A Composite](GS1-Composite-Symbols) is a variant of UPC-A that should be used when a CC-A or CC-B [GS1 composite](GS1-Composite-Symbols) 2D component is required.
* A UPC-A symbol can be converted to an [EAN-13](EAN-13) symbol by prefixing the GTIN-12 with 0 to make the equivalent GTIN-13.

Standards: ISO/IEC 15420, BS EN 797, GS1 General Specifications.

#### Data and Options

* The data field for a UPC-A may contain eleven or twelve digits, optionally followed by a space then two or five digits if an [EAN-2](EAN-2) or [EAN-5](EAN-5) add-on is required.
* Alternatively, the data field may contain seven or eight digits of a [UPC-E](UPC-E) to produce the equivalent UPC-A symbol.
* If eleven digits of primary data are supplied then the check digit is calculated automatically. Otherwise the provided check digit will be verified.
* The **includetext** option should normally be supplied.
* The **guarddescent** option controls how far the guard bars extend below the data bars, in multiples of the X-dimension (default: 5).
* The **addondescent** option controls how far the add-on bars extend below the baseline, in multiples of the X-dimension (defaults to the value of **guarddescent**).

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    012345000058
Options: includetext
Encoder: upca
```

```
Data:    01234500005
Options: includetext
Encoder: upca
```

![](images/upca-1.svg)

A symbol that includes a [five-digit add-on](EAN-5):

```
Data:    012345000058 54499
Options: includetext guardwhitespace
Encoder: upca
```

![](images/upca-2.svg)

