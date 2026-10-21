### GS1 Application Identifier Standard Format

Certain barcode symbologies (including [GS1-128](GS1-128), [GS1 DataBar Expanded](GS1-DataBar-Expanded), [GS1 DataMatrix](GS1-DataMatrix), [GS1 QR Code](GS1-QR-Code) and the GS1 Composite symbols, such as [GS1-128 Composite](GS1-128-Composite)) represent standardized GS1 data and require that their data field is provided in GS1 Application Identifier standard format, consisting of a concatenated string of _AIs_ along with their corresponding values.

The AIs are a set of several hundred two-, three- or four-digit prefixes written within parentheses that represent physical attributes and business information, e.g.

* _(00)_ is an eighteen-digit SSCC.
* _(01)_ is a fourteen-digit GTIN. A GTIN-13, GTIN-12 or GTIN-8 is written zero-filled on the left to fourteen digits.
* _(403)_ is a variable-length routing code.

The following input represents GTIN-14 _09521234543213_; Expiration Date _1 January 2010_; Batch _123ABC_; Serial _1234567890_:

```
(01)09521234543213(17)100101(10)123ABC(21)1234567890
```

Encoders for barcode symbologies that expect data in GS1 Application Identifier standard format will take care of parsing the input and inserting any necessary _FNC1_ characters to delimit variable length fields.

#### Encoding parentheses within Application Identifier data values

Instances of parentheses, `(` and `)`, within Application Identifier data values must be escaped using the [`parse` option](Input-Processing#parse) as `^040` and `^041`, respectively.


#### GS1 Application Identifier Linting

The input is checked against the structural rules for the GS1 Application Identifiers, as given in the [GS1 Barcode Syntax Dictionary](https://github.com/gs1/gs1-syntax-dictionary), unless the **dontlint** option is given. AIs that are mutually exclusive are refused. The Application Identifier definitions are provided in the [GS1 General Specifications](https://ref.gs1.org/standards/genspecs/).

#### Use of Group Separator character (GS; ASCII 29) as an AI separator

FNC1 is the canonical AI separator in GS1 symbols, and BWIPP encodes it by default. GS characters are tolerated as separators by the GS1 standards but not encouraged, and can produce larger symbols.

Where an application nevertheless mandates GS separators in GS1 DataMatrix, the [GS1 DataMatrix](GS1-DataMatrix) and [GS1 DataMatrix Rectangular](GS1-DataMatrix-Rectangular) encoders accept the **gssep** option, which retains BWIPP's validation of the AI data:

```
Data:    (01)09521234543213(17)100101(10)123ABC(21)1234567890
Options: gssep
Encoder: gs1datamatrix
```

For other symbologies, the message can be encoded manually with a general (non-GS1) encoder, without the benefit of BWIPP's validation of the AI data:

```
Data:    ^FNC1095212345432131710010110123ABC^GS211234567890
Options: parse parsefnc
Encoder: datamatrix
```
