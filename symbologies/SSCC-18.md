### SSCC-18

**SSCC-18** is an implementation of the [GS1-128](GS1-128) barcode symbology with _AI (00)_ that is typically used to encode a lone eighteen-digit shipping container serial number.

Note: SSCC-18 is a colloquial term used to describe a GS1-128 barcode symbol containing only an SSCC.

Also known as: NVE.

Misnomers: EAN-18.

Uses:

* The SSCC alone on the logistic (shipping) label of a pallet or other logistic unit.

Data syntax: [GS1 Application Identifiers](GS1-Application-Identifier-Standard-Format).

Standards: ISO/IEC 15417, ANSI/AIM BC4-1999 ISS, BS EN 799, GS1 General Specifications.

#### Data and Options

* The data field input must be a solitary _AI (00)_ with seventeen or eighteen digits of a Serial Shipping Container Code, i.e. `(00)...`.
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), as the GS1 General Specifications restrict element strings to a subset of it.
* Arbitrary spacing may be placed between the digits to format the human readable text without interfering with the encoded data.
* If seventeen digits of primary data are supplied then the check digit is calculated automatically. Otherwise the provided check digit will be verified.
* With **strictspec**, the **ast** option takes the [GS1-128](GS1-128) application standards, such as `ast=gs1.sst5` for a logistic label.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    (00)095287654321012346
Options: includetext
Encoder: sscc18
```

```
Data:    (00)09528765432101234
Options: includetext
Encoder: sscc18
```

![](images/sscc18-1.svg)
