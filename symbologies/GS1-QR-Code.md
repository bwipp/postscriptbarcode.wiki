### GS1 QR Code

**GS1 QR Code** is an implementation of the [QR Code](QR-Code) barcode symbology with [GS1 formatted data](GS1-Application-Identifier-Standard-Format).

Uses:

* Logistic (shipping) labels, beside the GS1-128 barcode or alone on small logistic units.
* Unit packets and aggregated packaging of tobacco products under EU traceability Regulation (EU) 2018/574.
* Returnable and individual assets, locations and documents (GRAI, GIAI, GLN, GDTI).
* Parts in manufacturing and in maintenance, repair and overhaul, and direct marking of items other than medical devices.
* Durable labels scanned from a long distance.
* Loyalty, membership and service cards (GSRN).

Variants:

* [GS1 Digital Link QR Code](GS1-Digital-Link-QR-Code) encodes GS1 data as a Digital Link URI.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 18004, ITS - QR Code, GS1 General Specifications.

#### Data and Options

* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* The **eclevel** option is used to specify the error correction level:
  * `eclevel=L` - Low
  * `eclevel=M` - Medium (default)
  * `eclevel=Q` - Quality
  * `eclevel=H` - High
* The **fixedeclevel** option will prevent the error correction level from being opportunistically raised when a better fit to the current matrix is possible.
* The **version** option is used to specify the size of the symbol, 1 to 40.
* If the **version** is unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data at the selected error correction level.
* With **strictspec**, the **ast** option sizes the symbol to a GS1 application standard, such as `ast=gs1.sst12.trade` for tobacco unit packets (with `eclevel=H`) and `ast=gs1.sst12.group` for aggregated packaging.

#### Examples

GTIN _9521234543213_; Extended packaging URL:

```
Data:    (01)09521234543213(8200)http://www.abc.net
Options:
Encoder: gs1qrcode
```

![](images/gs1qrcode-1.svg)

GTIN _9521234543213_; Extended packaging URL; Batch; Ship to location:

```
Data:    (01)09521234543213(8200)http://abc.net(10)XYZ(410)9501101020917
Options:
Encoder: gs1qrcode
```

![](images/gs1qrcode-2.svg)
