### GS1 Digital Link Data Matrix

**GS1 Digital Link Data Matrix** is an implementation of the [Data Matrix](Data-Matrix) (ECC 200) barcode symbology containing a [GS1 Digital Link URI](GS1-Digital-Link-URIs).

Uses:

* Specified for products whose 2D code a point-of-sale scanner reads for the GTIN and a phone opens as a web page (GS1 Digital Link), though not yet in general use.

Variants:

* [GS1 DataMatrix](GS1-DataMatrix) encodes GS1 data in Application Identifier format.

Data syntax: [GS1 Digital Link URI](GS1-Digital-Link-URIs).

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix, GS1 Digital Link Standard: URI Syntax.

#### Data and Options

* The data field input is provided as a [GS1 Digital Link URI](GS1-Digital-Link-URIs).
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 Digital Link URI Syntax restricts URIs to it, with other characters percent-encoded.
* The **includetext** option enables the display of HRI.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* The **format** option is used to specify the shape of the symbol, either `square` (default) or `rectangle`.
* The **columns** and **rows** options are used to specify the size of the symbol.
* The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are:
  * With `format=square`: _10x10_, _12x12_, _14x14_, _16x16_, _18x18_, _20x20_, _22x22_, _24x24_, _26x26_, _32x32_, _36x36_, _40x40_, _44x44_, _48x48_, _52x52_, _64x64_, _72x72_, _80x80_, _88x88_, _96x96_, _104x104_, _120x120_, _132x132_, _144x144_
  * With `format=rectangle`: _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_
* If **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol of the specified **format** that is the minimum size to represent the given data.

#### Examples

A GS1 Digital Link URI containing GTIN and additional data:

```
Data:    https://id.gs1.org/01/09521234543213/22/ABC%2d123?99=XYZ%2f987
Options:
Encoder: gs1dldatamatrix
```

![](images/gs1dldatamatrix-1.svg)

With human readable interpretation:

```
Data:    https://id.gs1.org/01/09521234543213/22/ABC%2d123?99=XYZ%2f987
Options: includetext
Encoder: gs1dldatamatrix
```

![](images/gs1dldatamatrix-2.svg)

Note: By default, the HRI displays only the primary key extracted from the Digital Link URI.

With full AI extraction into multiline HRI:

```
Data:    https://id.gs1.org/01/09521234543213/10/ABC123/21/12345
Options: includetext alttext=GTIN~~~~~~(01)~09521234543213|BATCH/LOT~(10)~ABC123|SERIAL~~~~(21)~12345
         alttextsubspace=~ alttextsplit=| textxalign=offright textxoffset=3
         textyalign=center textfont=Courier
Encoder: gs1dldatamatrix
```

![](images/gs1dldatamatrix-3.svg)
