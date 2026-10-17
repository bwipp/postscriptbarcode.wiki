### GS1 Composite Components

**GS1 Composite** symbols consist of a linear component beneath a 2D component (variations of [MicroPDF417](MicroPDF417) and [PDF417](PDF417)) used to encode supplementary [GS1 formatted data](GS1-Application-Identifier-Standard-Format). The 2D component is a CC-A, CC-B or CC-C component.

Uses:

* Regulated healthcare items not scanned at retail point of sale, carrying a batch and expiry date with the GTIN; consider [GS1 DataMatrix](GS1-DataMatrix), which GS1 prefers.

Variants:

* [EAN-13 Composite](EAN-13-Composite) has an [EAN-13](EAN-13) linear component.
* [EAN-8 Composite](EAN-8-Composite) has an [EAN-8](EAN-8) linear component.
* [UPC-A Composite](UPC-A-Composite) has a [UPC-A](UPC-A) linear component.
* [UPC-E Composite](UPC-E-Composite) has a [UPC-E](UPC-E) linear component.
* [GS1 DataBar Omnidirectional Composite](GS1-DataBar-Omnidirectional-Composite) has a [GS1 DataBar Omnidirectional](GS1-DataBar-Omnidirectional) linear component.
* [GS1 DataBar Stacked Omnidirectional Composite](GS1-DataBar-Stacked-Omnidirectional-Composite) has a [GS1 DataBar Stacked Omnidirectional](GS1-DataBar-Stacked-Omnidirectional) linear component.
* [GS1 DataBar Expanded Composite](GS1-DataBar-Expanded-Composite) has a [GS1 DataBar Expanded](GS1-DataBar-Expanded) linear component.
* [GS1 DataBar Expanded Stacked Composite](GS1-DataBar-Expanded-Stacked-Composite) has a [GS1 DataBar Expanded Stacked](GS1-DataBar-Expanded-Stacked) linear component.
* [GS1 DataBar Truncated Composite](GS1-DataBar-Truncated-Composite) has a [GS1 DataBar Truncated](GS1-DataBar-Truncated) linear component.
* [GS1 DataBar Stacked Composite](GS1-DataBar-Stacked-Composite) has a [GS1 DataBar Stacked](GS1-DataBar-Stacked) linear component.
* [GS1 DataBar Limited Composite](GS1-DataBar-Limited-Composite) has a [GS1 DataBar Limited](GS1-DataBar-Limited) linear component.
* [GS1-128 Composite](GS1-128-Composite) has a [GS1-128](GS1-128) linear component.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 24723, ITS EAN.UCC Composite Symbology, AIM ISS - EAN.UCC Composite Symbology, GS1 General Specifications.

#### Data and Options

* The data field consists of a primary and secondary component separated by a pipe `|` character.
* The data for the primary component (preceding the pipe) is entered in a format identical to the corresponding non-composite barcode symbology.
* The data for the 2D component (following the pipe) is entered in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* For maximum efficiency, if the data for the 2D component contains a number of application identifiers matching any of the specifications below then they should be provided in this given order:
  * `(11)...(10)...`
  * `(17)...(10)...`
  * `(90){0-3 digits not starting 0}{upper alpha}...`
* The **ccversion** option is used to select a specific 2D component, and is normally left to the default:
  * `ccversion=a` - [CC-A](#cc-a)
  * `ccversion=b` - [CC-B](#cc-b)
  * `ccversion=c` - [CC-C](#cc-c) ([GS1-128 Composite](GS1-128-Composite) only)
  * If **ccversion** is not specified a CC-A component will be selected if the data will fit, otherwise a CC-B component will be used. In the case of [GS1-128 Composite](GS1-128-Composite) a CC-C component will be used if the data does not fit within either a CC-A or CC-B component.
* The **gs1-cc** encoder draws the 2D component alone, and its **cccolumns** option sets the component's width in columns: 2 to 4 for CC-A and CC-B, and up to 30 for CC-C.

### CC-A

Isolated CC-A 2D component:

```
Data:    (01)09521234543213
Options: ccversion=a cccolumns=3
Encoder: gs1-cc
```

![](images/gs1composite-1.svg)

### CC-B

Isolated CC-B 2D component:

```
Data:    (01)09521234543213(3103)000123
Options: ccversion=b cccolumns=4
Encoder: gs1-cc
```

![](images/gs1composite-2.svg)

### CC-C

Isolated CC-C 2D component:

```
Data:    (02)09521234543213(37)24(10)1234567ABCDEFG
Options: ccversion=c cccolumns=5
Encoder: gs1-cc
```

![](images/gs1composite-3.svg)
