### GS1 DotCode

**GS1 DotCode** is an implementation of the [DotCode](DotCode) barcode symbology with [GS1 formatted](GS1-Application-Identifier-Standard-Format) data.

Uses:

* Unit packets of tobacco products under EU traceability Regulation (EU) 2018/574.

Variants:

* [DotCode](DotCode) is the base symbology without GS1-specific formatting.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: AIM - ISS DotCode, GS1 General Specifications.

#### Data and Options

* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* The **ratio** option is used to specify the aspect ratio of the symbol. The default is 1.5.
* The **columns** and **rows** options are used to specify the size of the symbol. When these are not specified a symbol is generated that maintains the selected aspect ratio.
* With **strictspec**, the **ast** option sizes the symbol to a GS1 application standard, such as `ast=gs1.sst12.trade` for tobacco unit packets.
* _Deprecated: Use only if performance is a concern._ The **fast** option is used to enable the optional high-speed symbol masking algorithm.

#### Examples

TPX _5vBZIF%!<B;?oa%_; GTIN _9521234543213_; Production date/time:

```
Data:    (235)5vBZIF%!<B;?oa%(01)09521234543213(8008)19052001
Options: rows=16
Encoder: gs1dotcode
```

![](images/gs1dotcode-1.svg)
