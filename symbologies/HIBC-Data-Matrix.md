### HIBC Data Matrix

**HIBC Data Matrix** is an implementation of the [Data Matrix](Data-Matrix) barcode symbology with [HIBC formatted](HIBC-Data-Structures) data.

Uses:

* Healthcare products and medical devices labelled to the Health Industry Bar Code (HIBC) standards, including the UDI of devices issued through HIBCC.
* Direct part marking of surgical instruments and other reusable medical devices.
* Patient wristbands, specimens, assets and records in healthcare provider facilities under the HIBC Provider Applications Standard.

Variants:

* [HIBC Data Matrix Rectangular](#hibc-data-matrix-rectangular) is equivalent to using `format=rectangle`.

Data syntax: [HIBC LIC/PAS](HIBC-Data-Structures).

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix, ANSI/HIBC Provider Applications Standard, ANSI/HIBC Supplier Labelling Standard, ANSI/HIBC Positive Identification for Patient Safety, ANSI/HIBC Syntax Standard.

#### Data and Options

* The data field input is provided as [HIBC LIC or PAS data](HIBC-Data-Structures), without the leading _+_, and contains only digits, capital letters, space and `-.$/+%`.
* The HIBC _+_ character is prefixed automatically.
* The mandatory HIBC check character is automatically appended to the input, unless **validatecheck** is given.
* The **validatecheck** option takes the last character of the data to be the check character and refuses the data if it is wrong.
* The data is checked against the [HIBC data structures](HIBC-Data-Structures#hibc-data-structure-linting).
* _Deprecated._ The **dontlint** option disables the data structure checks, allowing symbols to be generated for data that does not comply with the HIBC standards.

#### Example

```
Data:    A999BJC5D6E71
Options:
Encoder: hibcdatamatrix
```

![](images/hibcdatamatrix-1.svg)

### HIBC Data Matrix Rectangular

```
Data:    A999BJC5D6E71
Options:
Encoder: hibcdatamatrixrectangular
```

![](images/hibcdatamatrixrectangular-1.svg)
