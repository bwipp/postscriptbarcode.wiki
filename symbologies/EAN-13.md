### EAN-13

**EAN-13** is an extension of the [UPC-A](UPC-A) barcode symbology that usually carries a GTIN-13. It was designed by the International Article Numbering Association in 1976 for identification of retail goods at point of sale outside of the US.

An EAN-13 whose first digit is 0 has the same bars as the [UPC-A](UPC-A) carrying the remaining twelve digits: EAN-13 encodes its leading digit by mirroring some of the symbol characters in the left half, and for a leading 0 none are mirrored. Scanners transmit either as thirteen digits after the symbology identifier `]E0`, so a reader that reports such a symbol as a UPC-A has decoded the same data. Where a GTIN must fill a fixed fourteen-digit field, GS1 zero-fills it on the left; a GTIN-12's own leading zeros are part of its company prefix, so they must be kept.

Also known as: EAN, European Article Number, International Article Number, JAN, JAN-13, IAN, WPC, SAAN, UCCET, ABAC, BCCI, ICA, MANA, KANC, ANA, ANC.

Misnomers: UCC-13, GTIN-13

Uses:

* Retail products scanned at point of sale.
* In-store items, such as weighed goods with price-embedded labels from a scale, using restricted circulation numbers (beginning 02, 04 or 20 to 29).

Variants:

* EAN-13+2 is an extension of EAN-13 that includes a [two-digit add-on](EAN-2).
* EAN-13+5 is an extension of EAN-13 that includes a [five-digit add-on](EAN-5).
* EAN-99 is a special form of EAN-13 starting with `99` that is used as an in-store coupon.
* [EAN-8](EAN-8) is a barcode symbology derived from EAN-13 that is designed for small packaging. It uses a distinct numbering system based on GTIN-8.
* [ISBN](ISBN) is a variant of EAN-13 used to identify books.
* [ISMN](ISMN) is a variant of EAN-13 used to identify printed music.
* [ISSN](ISSN) is a variant of EAN-13 used to identify periodicals.
* [EAN-13 Composite](GS1-Composite-Symbols) is a variant of EAN-13 that should be used when a CC-A or CC-B  GS1 Composite 2D component is required.

Standards: ISO/IEC 15420, BS EN 797, GS1 General Specifications.

#### Data and Options

* The data field for an EAN-13 may contain twelve or thirteen digits, optionally followed by a space then two or five digits if an [EAN-2](EAN-2) or [EAN-5](EAN-5) add-on is required.
* If twelve digits of primary data are supplied then the check digit is calculated automatically. Otherwise the provided check digit will be verified.
* The **includetext** option should normally be supplied.
* The **guardwhitespace** option enables the display of whitespace guard marks.
* The **guarddescent** option controls how far the guard bars extend below the data bars, in multiples of the X-dimension (default: 5).
* The **addondescent** option controls how far the add-on bars extend below the baseline, in multiples of the X-dimension (defaults to the value of **guarddescent**).

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    9520123456788
Options: includetext guardwhitespace
Encoder: ean13
```

```
Data:    952012345678
Options: includetext guardwhitespace
Encoder: ean13
```

![](images/ean13-1.svg)

A symbol that includes a [five-digit add-on](EAN-5):

```
Data:    952012345678 54499
Options: includetext guardwhitespace
Encoder: ean13
```

![](images/ean13-2.svg)

