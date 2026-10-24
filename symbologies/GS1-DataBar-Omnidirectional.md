### GS1 DataBar Omnidirectional

**GS1 DataBar Omnidirectional** is a fixed-length, linear barcode symbology that can be used to encode a GTIN-14 for use at point of sale.

Also known as: RSS-14.

Uses:

* Small retail items scanned at point of sale, such as loose fresh produce.

Variants:

* [GS1 DataBar Stacked Omnidirectional](GS1-DataBar-Stacked-Omnidirectional) is a variant of GS1 DataBar Omnidirectional for use where a taller, narrower symbol is required.
* [GS1 DataBar Truncated](GS1-DataBar-Truncated) is a variant of GS1 DataBar Omnidirectional of reduced height for items not scanned at point of sale.
* [GS1 DataBar Omnidirectional Composite](GS1-DataBar-Omnidirectional-Composite) is a variant of GS1 DataBar Omnidirectional that should be used when a CC-A or CC-B GS1 composite 2D component is required.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), AIM ISS - Reduced Space Symbology (RSS), GS1 General Specifications.

#### Data and Options

* The data field input must be a solitary _AI (01)_ with thirteen or fourteen digits of a GTIN, i.e. `(01)...`.
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* If thirteen digits of _AI (01)_ data are supplied then the check digit is calculated automatically, otherwise the provided check digit will be verified.
* _Deprecated: For internal use._ The **linkage** option signifies the presence of a GS1 composite 2D component.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    (01)09521234543213
Options: 
Encoder: databaromni
```

```
Data:    (01)0952123454321
Options: 
Encoder: databaromni
```

![](images/databaromni-1.svg)
