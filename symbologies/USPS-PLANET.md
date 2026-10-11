### USPS PLANET

The **USPS PLANET** barcode symbology is used by the US Postal Service to track letter mail.

Uses:

* US mail, superseded by the [USPS Intelligent Mail](USPS-Intelligent-Mail) barcode.

Standards: USPS Publication 25.

#### Data and Options

* The data field contains eleven or thirteen digits, without dashes.
* The mandatory check digit is calculated automatically, unless **validatecheck** is given.
* The **validatecheck** option takes the last digit of the data to be the check digit and refuses the data if it is wrong.
* The **includecheckintext** option makes the check digit appear in the human readable text.

#### Examples

An 11-digit PLANET code:

```
Data:    01234567890
Options:
Encoder: planet
```

![](images/planet-1.svg)
