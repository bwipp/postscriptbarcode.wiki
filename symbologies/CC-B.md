### CC-B

**CC-B** is a 2D component of a GS1 Composite symbol: a [MicroPDF417](MicroPDF417) symbol that begins with codeword 920. It encodes up to 338 digits in 10 to 44 rows of 2 to 4 columns.

Uses:

* The 2D component of a GS1 Composite symbol with any linear component ([EAN-13 Composite](EAN-13-Composite), [UPC-A Composite](UPC-A-Composite), [EAN-8 Composite](EAN-8-Composite), [UPC-E Composite](UPC-E-Composite), [GS1-128 Composite](GS1-128-Composite), [GS1 DataBar Omnidirectional Composite](GS1-DataBar-Omnidirectional-Composite), [GS1 DataBar Stacked Composite](GS1-DataBar-Stacked-Composite), [GS1 DataBar Stacked Omnidirectional Composite](GS1-DataBar-Stacked-Omnidirectional-Composite), [GS1 DataBar Truncated Composite](GS1-DataBar-Truncated-Composite), [GS1 DataBar Limited Composite](GS1-DataBar-Limited-Composite), [GS1 DataBar Expanded Composite](GS1-DataBar-Expanded-Composite), [GS1 DataBar Expanded Stacked Composite](GS1-DataBar-Expanded-Stacked-Composite)), for data that exceeds the capacity of [CC-A](CC-A).

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24723, ITS EAN.UCC Composite Symbology, AIM ISS - EAN.UCC Composite Symbology, GS1 General Specifications.

#### Data and Options

* The **gs1-cc** encoder draws the 2D component alone, so that it can be printed separately from its linear component. The GS1 Composite encoders draw it with its linear component.
* The data field input is provided in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* For maximum efficiency, if the data for the 2D component contains a number of application identifiers matching any of the specifications below then they should be provided in this given order:
  * `(11)...(10)...`
  * `(17)...(10)...`
  * `(90){0-3 digits not starting 0}{upper alpha}...`
* The `ccversion=b` option selects CC-B.
* The **cccolumns** option sets the width of the component in columns, 2 to 4.

#### Example

Isolated CC-B 2D component:

```
Data:    (01)09521234543213(3103)000123
Options: ccversion=b cccolumns=4
Encoder: gs1-cc
```

![](images/gs1composite-2.svg)
