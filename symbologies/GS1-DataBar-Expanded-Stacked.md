### GS1 DataBar Expanded Stacked

**GS1 DataBar Expanded Stacked** is a variable-length, stacked-linear barcode symbology that can be used to encode a GTIN-14 alongside a number of other application identifiers for use at point of sale.

Also known as: RSS Expanded Stacked.

Uses:

* Fresh and variable-measure products scanned at point of sale whose packaging is too narrow for GS1 DataBar Expanded, carrying a weight, price, expiry date or batch with the GTIN.
* Manufacturer coupons in the US and Canada (see [GS1 North American Coupon Code](GS1-North-American-Coupon-Code)).
* Healthcare packaging carrying a batch or expiry date with the GTIN.
* Patient wristbands and loyalty cards (GSRN).

Variants:

* [GS1 DataBar Expanded](GS1-DataBar-Expanded) is a variant of GS1 DataBar Expanded Stacked for use where a shorter, wider symbol is required.
* [GS1 DataBar Expanded Stacked Composite](GS1-Composite-Symbols) is a variant of GS1 DataBar Expanded Stacked that should be used when a CC-A or CC-B GS1 composite 2D component is required.
* [GS1 North American Coupon Code](GS1-North-American-Coupon-Code) is an application of GS1 DataBar Expanded for use with a paperless coupon system.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), AIM ISS - Reduced Space Symbology (RSS), GS1 General Specifications.

#### Data and Options

* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* If the data contains a number of application identifiers matching any of the specifications below then they should be provided in this given order for maximum encoding efficiency:
  * `(01)9...(3103)...` (this and the next four only when no other AIs follow)
  * `(01)9...(3202)...`
  * `(01)9...(3203)...`
  * `(01)9...(310x/320x)...(11/13/15/17)...`
  * `(01)9...(310x/320x)...`
  * `(01)9...(392x)...`
  * `(01)9...(393x)...`
  * `(01)...`
* The **segments** option is used to specify the maximum number of segments per row, an even number from _2_ to _22_. The default is _4_.
* The **barxmult** option specifies the height of each row in modules, at least _34_. The default is _34_.
* _Deprecated: For internal use._ The **linkage** option signifies the presence of a GS1 composite 2D component.

#### Examples

GTIN _9521234543213_; Weight _0.123kg_:

```
Data:    (01)09521234543213(3103)000123
Options: segments=4
Encoder: databarexpandedstacked
```

![](images/databarexpandedstacked-1.svg)
