## GS1 Application Identifier Standard Format

Certain barcode symbologies (including [GS1-128](GS1-128), [GS1 DataBar Expanded](GS1-DataBar-Expanded), [GS1 DataMatrix](GS1-DataMatrix), [GS1 QR Code](GS1-QR-Code) and [GS1 Composite Symbols](GS1-Composite-Symbols)) represent standardized GS1 data and require that their data field is provided in GS1 Application Identifier standard format, consisting of a concatenated string of _AIs_ along with their corresponding values.

The AIs are a set of approximately one hundred two-, three- or four-digit prefixes written within parentheses that represent physical attributes and business information, e.g.

* _(00)_ is an eighteen-digit SSCC.
* _(01)_ is a fourteen-digit GTIN.
* _(403)_ is a variable-length routing code.

The following input represents GTIN-14 _09521234543213_; Expiration Date _1 January 2010_; Batch _123ABC_; Serial _1234567890_:

```
(01)09521234543213(17)100101(10)123ABC(21)1234567890
```

Encoders for barcode symbologies that expect data in GS1 Application Identifier standard format will take care of parsing the input and inserting any necessary _FNC1_ characters to delimit variable length fields.

#### Encoding parentheses within Application Identifier data values

Instances of parentheses, `(` and `)`, within Application Identifier data values must be escaped using the [`parse` option](Input-Processing#parse) as `^040` and `^041`, respectively.


#### GS1 Application Identifier Linting

The input is checked against the structural rules for the GS1 Application Identifiers, as described in [this article](https://www.linkedin.com/pulse/gs1-application-identifier-syntax-dictionary-terry-burton/), unless the **dontlint** option is given. The Application Identifier definitions are provided in the [GS1 General Specifications](http://www.gs1.org/barcodes-epcrfid-id-keys/gs1-general-specifications).
