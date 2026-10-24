### HIBC Code 128

**HIBC Code 128** is an implementation of the [Code 128](Code-128) barcode symbology with [HIBC formatted](HIBC-Data-Structures) data.

Uses:

* Healthcare products and medical devices labelled to the Health Industry Bar Code (HIBC) standards, including the UDI of devices issued through HIBCC.
* Single-field data in healthcare provider facilities, such as purchase orders, under the HIBC Provider Applications Standard; consider [HIBC Data Matrix](HIBC-Data-Matrix) for multiple fields.

Data syntax: [HIBC LIC/PAS](HIBC-Data-Structures).

Standards: ISO/IEC 15417, ANSI/AIM BC4 - ISS Code 128, BS EN 799, ANSI/HIBC Provider Applications Standard, ANSI/HIBC Supplier Labelling Standard, ANSI/HIBC Positive Identification for Patient Safety, ANSI/HIBC Syntax Standard.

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
Options: includetext
Encoder: hibccode128
```

![](images/hibccode128-1.svg)
