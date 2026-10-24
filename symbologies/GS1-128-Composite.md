### GS1-128 Composite

**GS1-128 Composite** is a GS1 Composite symbol with a [GS1-128](GS1-128) linear component beneath a [CC-A](CC-A), [CC-B](CC-B) or [CC-C](CC-C) 2D component that encodes supplementary [GS1 formatted data](GS1-Application-Identifier-Standard-Format).

Uses:

* Regulated healthcare items not scanned at retail point of sale, carrying a batch and expiry date with the GTIN; consider [GS1 DataMatrix](GS1-DataMatrix), which GS1 prefers.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 15417, ANSI/AIM BC4-1999 ISS, BS EN 799, ISO/IEC 24723, ITS EAN.UCC Composite Symbology, AIM ISS - EAN.UCC Composite Symbology, GS1 General Specifications.

#### Data and Options

* The data field consists of a primary and secondary component separated by a pipe `|` character.
  * The data for the primary component (preceding the pipe) is entered in a format identical to [GS1-128](GS1-128).
  * The data for the 2D component (following the pipe) is entered in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* Note that it is not necessary to specify _FNC1_ characters since the encoder will insert these automatically where necessary.
* _Deprecated._ The **dontlint** option disables GS1 Application Identifier syntax validation allowing images to be generated for input that does not comply with GS1 standards.
* For maximum efficiency, if the data for the 2D component contains a number of application identifiers matching any of the specifications below then they should be provided in this given order:
  * `(11)...(10)...`
  * `(17)...(10)...`
  * `(90){0-3 digits not starting 0}{upper alpha}...`
* The **ccversion** option selects the 2D component, and is normally left to the default:
  * `ccversion=a` - [CC-A](CC-A)
  * `ccversion=b` - [CC-B](CC-B)
  * `ccversion=c` - [CC-C](CC-C)
  * If **ccversion** is not specified a CC-A component will be selected if the data will fit, otherwise a CC-B component, and otherwise a CC-C component.
* A CC-A or CC-B component has 4 columns, to match the width of the linear component.
* A CC-C component is normally as wide as the linear component; the **cccolumns** option sets its width in columns, up to 30.

#### Example

GS1-128 Composite with a CC-A 2D component:

```
Data:    (01)09521234543213|(21)A1B2C3D4E5F6G7H8
Options: 
Encoder: gs1-128composite
```

![](images/ean128composite-1.svg)

GS1-128 Composite with a CC-C 2D component:

```
Data:    (00)095287654321012346|(02)09521234543213(37)24(10)1234567ABCDEFG
Options: ccversion=c
Encoder: gs1-128composite
```

![](images/ean128composite-2.svg)
