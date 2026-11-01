### GS1 Digital Link QR Code

**GS1 Digital Link QR Code** is an implementation of the [QR Code](QR-Code) barcode symbology containing a [GS1 Digital Link URI](GS1-Digital-Link-URIs).

Uses:

* Retail product packaging that a phone opens as a web page and a 2D point-of-sale scanner reads for the GTIN, one of the symbols that GS1 US's [Sunrise 2027](https://www.gs1us.org/industries-and-insights/by-topic/sunrise-2027) initiative aims for scanners to read. Until they do, products usually also carry their EAN/UPC barcode.

Variants:

* [GS1 QR Code](GS1-QR-Code) encodes GS1 data in Application Identifier format.

Data syntax: [GS1 Digital Link URI](GS1-Digital-Link-URIs).

Standards: ISO/IEC 18004, ITS - QR Code, GS1 Digital Link Standard: URI Syntax.

#### Data and Options

* The data field input is provided as a [GS1 Digital Link URI](GS1-Digital-Link-URIs).
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 Digital Link URI Syntax restricts URIs to it, with other characters percent-encoded.
* The **includetext** option enables the display of HRI.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* The **eclevel** option is used to specify the error correction level:
  * `eclevel=L` - Low
  * `eclevel=M` - Medium (default)
  * `eclevel=Q` - Quality
  * `eclevel=H` - High
* The **fixedeclevel** option will prevent the error correction level from being opportunistically raised when a better fit to the current matrix is possible.
* The **version** option is used to specify the size of the symbol, 1 to 40.
* If the **version** is unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data at the selected error correction level.

#### Examples

A GS1 Digital Link URI containing GTIN and additional data:

```
Data:    https://id.gs1.org/01/09521234543213/22/ABC%2d123?99=XYZ%2f987
Options:
Encoder: gs1dlqrcode
```

![](images/gs1dlqrcode-1.svg)

With human readable interpretation:

```
Data:    https://id.gs1.org/01/09521234543213/22/ABC%2d123?99=XYZ%2f987
Options: includetext
Encoder: gs1dlqrcode
```

![](images/gs1dlqrcode-2.svg)

Note: By default, the HRI displays only the primary key extracted from the Digital Link URI.

With full AI extraction into multiline HRI:

```
Data:    https://id.gs1.org/01/09521234543213/10/ABC123/21/12345
Options: includetext alttext=(01)~09521234543213|(10)~ABC123|(21)~12345
         alttextsubspace=~ alttextsplit=| textxalign=offright textxoffset=5
         textyalign=center
Encoder: gs1dlqrcode
```

![](images/gs1dlqrcode-4.svg)

With a "P.o.S. ready" brand:

```
Data:    https://id.gs1.org/01/09521234543213/22/ABC%2d123?99=XYZ%2f987
Options: includetext extratext=P.o.S.~ready extratextsubspace=~
         extratextfont=Helvetica extratextsize=5 extratextyoffset=5
Encoder: gs1dlqrcode
```

![](images/gs1dlqrcode-3.svg)
