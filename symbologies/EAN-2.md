### EAN-2

**EAN-2** is the two-digit add-on code that accompanies an EAN or UPC type barcode symbol such as an [ISSN](ISSN).

Also known as: Two-Digit Add-On, Two-Digit Supplement, UPC-2.

Uses:

* The issue number of a magazine or other periodical, beside its ISSN or UPC barcode.

Standards: ISO/IEC 15420, GS1 General Specifications.

Note: The use of a two-digit add-on with EAN-8 is not defined by any symbology standard.

_Deprecated._ Standalone use of the EAN-2 encoder is discouraged. It is better to include an add-on by specifying the supplement's value as an extension to the data for the primary symbol. For example, `0317-8471 03 17` for a symbol representing the ISSN 0317-8471 (having sequence number 03) and with issue number 17 denoted using a two-digit add-on.


#### Data and Options

* The data field must contain two digits.
* For a periodical, the add-on usually carries the issue number, such as `01` to `12` for a monthly or `01` to `53` for a weekly, according to the [PPA's barcoding guidelines](https://ppa.co.uk/wp-content/uploads/2022/08/PPA_Best_Practice_for_Bar_Code_Guidelines.pdf).
* The **includetext** option should normally be supplied.

#### Examples

A standalone two-digit add-on:

```
Data:    05
Options: includetext guardwhitespace
Encoder: ean2
```

![](images/ean2-1.svg)
