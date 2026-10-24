### GS1 DataBar Limited

**GS1 DataBar Limited** is a fixed-length, linear barcode symbology that can be used to encode a GTIN-14 beginning with _0_ or _1_ on items not scanned at point of sale.

Also known as: RSS Limited.

Uses:

* Small items not scanned at point of sale, such as healthcare products.

Variants:

* [GS1 DataBar Limited Composite](GS1-DataBar-Limited-Composite) is a variant of GS1 DataBar Limited that should be used when a CC-A or CC-B GS1 composite 2D component is required.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), AIM ISS - Reduced Space Symbology (RSS), GS1 General Specifications.

#### Data and Options

* The data field input must be a solitary _AI (01)_ with thirteen or fourteen digits of a GTIN starting with _0_ or _1_, i.e. `(01)0...` or `(01)1...`.
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* If thirteen digits of _AI (01)_ data are supplied then the check digit is calculated automatically, otherwise the provided check digit will be verified.
* _Deprecated: For internal use._ The **linkage** option signifies the presence of a GS1 composite 2D component.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    (01)09521234543213
Options: 
Encoder: databarlimited
```

```
Data:    (01)0952123454321
Options: 
Encoder: databarlimited
```

![](images/databarlimited-1.svg)
