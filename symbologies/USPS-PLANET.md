### USPS PLANET

The **USPS PLANET** barcode symbology is used by the US Postal service to encode the ZIP code information on letter mail.

Standards: USPS Publication 25.

#### Data and Options

* The data field contains eleven or thirteen digits, without dashes.
* The mandatory checksum is calculated automatically and must not be included in the data field.

#### Examples

An 11-digit ZIP code:

```
Data:   01234567890
Options:
Encoder: planet
```

![](images/planet-1.svg)
