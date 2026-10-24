### Plessey

**Plessey** is a continuous, arbitrary length barcode symbology for encoding hexadecimal data.

Variants:

* [MSI Modified Plessey](MSI-Plessey) is a variant of the Plessey (UK) barcode developed by the MSI Data Corporation.
* [Anker Code](Anker-Code) is a variant of the Plessey barcode used by Anker point of sale systems.

#### Data and Options

* The data can contain any of the following:
  * Digits `0-9`
  * Capital letters `A-F`
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* Two mandatory check characters implementing a CRC check are automatically included.
* The **validatecheck** option takes the last two characters of the data to be the check characters and refuses the data if they are wrong.
* The **includecheckintext** option makes the calculated check characters appear in the human readable text.
* The **unidirectional** option generates a unidirectional Plessey symbol.

#### Examples

Equivalent symbols, the latter displaying the two mandatory check characters:

```
Data:    01234ABCD
Options: includetext
Encoder: plessey
```

![](images/plessey-1.svg)

```
Data:    01234ABCD
Options: includetext includecheckintext
Encoder: plessey
```

![](images/plessey-2.svg)

A unidirectional symbol:

```
Data:    01234ABCD
Options: unidirectional
Encoder: plessey
```

![](images/plessey-3.svg)

