GS1 DataBar Stacked Omnidirectional
-----------------------------------

**GS1 DataBar Stacked Omnidirectional** is a fixed-length, stacked linear barcode symbology that can be used to encode a GTIN-14 for use a point of sale.

Also known as: RSS-14 Stacked Omnidirectional.

Variants:

  * [GS1 DataBar Omnidirectional](GS1-DataBar-Omnidirectional) is a variant of GS1 DataBar Stacked Omnidirectional for use where a shorter, wider symbol is required.
  * [GS1 DataBar Stacked Omnidirectional Composite](GS1-Composite-Symbols) is a variant of GS1 DataBar Stacked Omnidirectional that should be used when a CC-A or CC-B [GS1 composite](GS1-Composite-Symbols) 2D component is required.

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), AIM ISS - Reduced Space Symbology (RSS), GS1 General Specifications.

### Data and Options

  * The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format) and must be a solitary _AI (01)_ with thirteen or fourteen digits of a GTIN, i.e. `(01)...`.
  * If thirteen digits of _AI (01)_ data are supplied then the check digit is calculated automatically, otherwise the digits are encoded as supplied.
  * The **linkage** option signifies the presence of a GS1 composite 2D component.

### Examples

Identical symbols, input provided with and without a check digit:

```
0 0 moveto ((01)24012345678905) ()
/databarstackedomni /uk.co.terryburton.bwipp findresource exec
```

```
0 0 moveto ((01)2401234567890) ()
/databarstackedomni /uk.co.terryburton.bwipp findresource exec
```

![](images/databarstackedomni-1.png)
