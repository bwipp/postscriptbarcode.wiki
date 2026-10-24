### HIBC PDF417

**HIBC PDF417** is an implementation of the [PDF417](PDF417) barcode symbology with [HIBC formatted](HIBC-Data-Structures) data.

Uses:

* Data in the HIBC data structures where trading partners agree on PDF417, which the HIBC labelling standards do not specify; consider [HIBC Data Matrix](HIBC-Data-Matrix).

Data syntax: [HIBC LIC/PAS](HIBC-Data-Structures).

Standards: ISO/IEC 15438, DD ENV 12925, AIM USS - PDF417, ANSI/HIBC Provider Applications Standard, ANSI/HIBC Supplier Labelling Standard, ANSI/HIBC Positive Identification for Patient Safety, ANSI/HIBC Syntax Standard.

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
Encoder: hibcpdf417
```

![](images/hibcpdf417-1.svg)
