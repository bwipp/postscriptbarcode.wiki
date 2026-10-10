### USPS POSTNET

The **USPS POSTNET** barcode symbology is used by the US Postal service to encode the ZIP code information on letter mail.

Uses:

* US mail, superseded by the [USPS Intelligent Mail](USPS-Intelligent-Mail) barcode.

Standards: USPS Publication 25.

#### Data and Options

* The data field contains the digits from the ZIP code, without dashes.
* The mandatory checksum is calculated automatically and must not be included in the data field.

#### Examples

A ZIP+4+delivery point code:

```
Data:    12345123412
Options:
Encoder: postnet
```

![](images/postnet-1.svg)
