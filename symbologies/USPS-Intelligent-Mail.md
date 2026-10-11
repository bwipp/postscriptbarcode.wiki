### USPS Intelligent Mail

The **USPS Intelligent Mail** barcode is used by the US Postal Service to encode the delivery and sender information on letter mail.

Also known as: USPS OneCode.

Uses:

* US letters and flats, for automation prices and tracking.

Standards: USPS-B-3200.

#### Data and Options

* The data contains 20, 25, 29 or 31 digits representing the following:
  * Barcode Identifier - two digits
  * Service Type Identifier - three digits
  * Mailer ID, Sequence Number - either six then nine digits respectively or nine then six digits respectively
  * Delivery Point ZIP Code - none, five, nine or eleven digits
* An 11-bit CRC is added automatically.

#### Examples

A 31-digit mail tracking barcode:

```
Data:    0123456709498765432101234567891
Options: includetext
Encoder: onecode
```

![](images/onecode-1.svg)
