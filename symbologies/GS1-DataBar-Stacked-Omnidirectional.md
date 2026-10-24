### GS1 DataBar Stacked Omnidirectional

**GS1 DataBar Stacked Omnidirectional** is a fixed-length, stacked linear barcode symbology that can be used to encode a GTIN-14 for use at point of sale.

Also known as: RSS-14 Stacked Omnidirectional.

Uses:

* Small retail items scanned at point of sale, such as loose fruit and vegetables.

Variants:

* [GS1 DataBar Omnidirectional](GS1-DataBar-Omnidirectional) is a variant of GS1 DataBar Stacked Omnidirectional for use where a shorter, wider symbol is required.
* [GS1 DataBar Stacked Omnidirectional Composite](GS1-DataBar-Stacked-Omnidirectional-Composite) is a variant of GS1 DataBar Stacked Omnidirectional that should be used when a CC-A or CC-B GS1 composite 2D component is required.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), AIM ISS - Reduced Space Symbology (RSS), GS1 General Specifications.

#### Data and Options

* The data field input must be a solitary _AI (01)_ with thirteen or fourteen digits of a GTIN, i.e. `(01)...`.
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* If thirteen digits of _AI (01)_ data are supplied then the check digit is calculated automatically, otherwise the provided check digit will be verified.
* The **barxmult** option specifies the height of each row in modules, at least _33_. The default is _33_.
* _Deprecated: For internal use._ The **linkage** option signifies the presence of a GS1 composite 2D component.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    (01)24012345678905
Options: 
Encoder: databarstackedomni
```

```
Data:    (01)2401234567890
Options: 
Encoder: databarstackedomni
```

![](images/databarstackedomni-1.svg)
