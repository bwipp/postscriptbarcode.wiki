### HIBC MicroPDF417

**HIBC MicroPDF417** is an implementation of the [MicroPDF417](MicroPDF417) barcode symbology with [HIBC formatted](HIBC-Data-Structures) data.

Uses:

* Existing labels made to the editions of the HIBC Supplier Labeling Standard that permit MicroPDF417; consider [HIBC Data Matrix](HIBC-Data-Matrix) for new labelling.

Data syntax: [HIBC LIC/PAS](HIBC-Data-Structures).

Standards: ISO/IEC 24728, AIM ISS - MicroPDF417, ANSI/HIBC Provider Applications Standard, ANSI/HIBC Supplier Labelling Standard, ANSI/HIBC Positive Identification for Patient Safety, ANSI/HIBC Syntax Standard.

#### Data and Options

* The data field input is provided as [HIBC LIC or PAS data](HIBC-Data-Structures), without the leading _+_, and contains only digits, capital letters, space and `-.$/+%`.
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII), whose characters the HIBC standards use.
* The HIBC _+_ character is prefixed automatically.
* The mandatory HIBC check character is automatically appended to the input, unless **validatecheck** is given.
* The **validatecheck** option takes the last character of the data to be the check character and refuses the data if it is wrong.
* The data is checked against the [HIBC data structures](HIBC-Data-Structures#hibc-data-structure-linting).
* _Deprecated._ The **dontlint** option disables the data structure checks, allowing symbols to be generated for data that does not comply with the HIBC standards.

#### Example

```
Data:    A999BJC5D6E71
Options: 
Encoder: hibcmicropdf417
```

![](images/hibcmicropdf417-1.svg)
