### GS1 DataMatrix

**GS1 DataMatrix** is an implementation of the [Data Matrix](Data-Matrix) (ECC 200) barcode symbology with [GS1 formatted](GS1-Application-Identifier-Standard-Format) data.

Uses:

* Healthcare: human and veterinary pharmaceutical (drug) packs (including the EU Falsified Medicines Directive and the US Drug Supply Chain Security Act) and medical devices (UDI).
* Direct part marking, such as by laser, chemical etching or dot peen.
* Retail point of sale in 2D, one of the symbols that GS1 US's [Sunrise 2027](https://www.gs1us.org/industries-and-insights/by-topic/sunrise-2027) initiative aims for scanners to read.
* Unit packets and aggregated packaging of tobacco products under EU traceability Regulation (EU) 2018/574.
* Patient wristbands and staff identification in hospitals (GSRN).
* Logistic (shipping) labels, beside the GS1-128 barcode or alone on small logistic units.
* Returnable and individual assets (GRAI, GIAI).

Variants:

* [GS1 DataMatrix Rectangular](GS1-DataMatrix-Rectangular) is equivalent to using `format=rectangle`.
* [GS1 Digital Link Data Matrix](GS1-Digital-Link-Data-Matrix) encodes GS1 data as a Digital Link URI.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix, GS1 General Specifications.

#### Data and Options

* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* The **gssep** option separates the AIs with _GS_ (ASCII 29) characters in place of _FNC1_. The GS1 standards tolerate this but do not encourage it. It is intended only for applications that mandate it, since a reader that conforms to the standards transmits either separator as _GS_. See [Use of Group Separator character as an AI separator](GS1-Application-Identifier-Standard-Format#use-of-group-separator-character-gs-ascii-29-as-an-ai-separator).
* The **format** option is used to specify the shape of the symbol, either `square` (default) or `rectangle`.
* The **columns** and **rows** options are used to specify the size of the symbol.
* The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are:
  * With `format=square`: _10x10_, _12x12_, _14x14_, _16x16_, _18x18_, _20x20_, _22x22_, _24x24_, _26x26_, _32x32_, _36x36_, _40x40_, _44x44_, _48x48_, _52x52_, _64x64_, _72x72_, _80x80_, _88x88_, _96x96_, _104x104_, _120x120_, _132x132_, _144x144_
  * With `format=rectangle`: _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_
* If **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol of the specified **format** that is the minimum size to represent the given data.
* With **strictspec**, the **ast** option sizes the symbol to a GS1 application standard, such as:
  * `ast=gs1.sst6` - healthcare primary packaging, such as a blister or vial
  * `ast=gs1.sst8` - healthcare packs also scanned in general distribution
  * `ast=gs1.sst10` - healthcare packs dispensed to the patient, such as an outer pack carrying the EU Falsified Medicines Directive's unique identifier
  * `ast=gs1.sst7.dpm.a` - direct part marking with a connected finder pattern, such as by laser or chemical etching
  * `ast=gs1.sst7.dpm.b` - direct part marking with separate modules, such as by dot peen
  * `ast=gs1.sst12.trade`, `ast=gs1.sst12.group` - tobacco unit packets, and aggregated packaging

#### Examples

GTIN _9521234543213_; Weight _0.123kg_:

```
Data:    (01)09521234543213(3103)000123
Options:
Encoder: gs1datamatrix
```

![](images/gs1datamatrix-1.svg)
