### GS1 North American Coupon Code

**GS1 North American Coupon Code** is an implementation of the [GS1 DataBar Expanded](GS1-DataBar-Expanded) barcode symbology with AI (8110) that is used as a paperless coupon system at point of sale.

Also known as: GS1 DataBar Coupon, U.S. Coupon Code.

Standards: North American Coupon Application Guideline Using GS1 DataBar Expanded Symbols, ISO/IEC 24724, GS1 General Specifications.

#### Data and Options

* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format) and must be a solitary AI (8110).
* The **segments** option is used to specify the maximum number of segments per row which must be an even number. The default is _4_.
* The following options are also relevant to this barcode symbology:
  * **coupontextfont**: PostScript font name for text above symbol
  * **coupontextsize**: Font size for the text above symbol, in points
  * **coupontextxoffset**: Horizontal position of ISBN text, in points
  * **coupontextyoffset**: Vertical position of ISBN text, in points


#### Examples

A coupon code with eight segments per row:

```
Data:    (8110)106141416543213500110000310123196000
Options: includetext segments=8
Encoder: gs1northamericancoupon
```

![](images/gs1northamericancoupon-1.svg)
