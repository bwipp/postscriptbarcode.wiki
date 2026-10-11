## HIBC Symbols

**HIBC barcodes** use a number of general symbologies as carrier symbols for data structured according to the LIC and PAS structured data definitions.

Uses:

* Healthcare products and medical devices labelled to the Health Industry Bar Code (HIBC) standards, including the UDI of devices issued through HIBCC.

Variants:

* [HIBC Code 39](#hibc-code-39) is a variant of [Code 39](Code-39).
* [HIBC Code 128](#hibc-code-128) is a variant of [Code 128](Code-128).
* [HIBC PDF417](#hibc-pdf417) is a variant of [PDF417](PDF417).
* [HIBC MicroPDF417](#hibc-micropdf417) is a variant of [MicroPDF417](MicroPDF417).
* [HIBC QR Code](#hibc-qr-code) is a variant of [QR Code](QR-Code).
* [HIBC Data Matrix](#hibc-data-matrix) is a variant of [Data Matrix](Data-Matrix).
* [HIBC Data Matrix Rectangular](#hibc-data-matrix-rectangular) is a variant of [Data Matrix Rectangular](Data-Matrix-Rectangular).
* [HIBC Codablock F](#hibc-codablock-f) is a variant of [Codablock F](Codablock-F).
* [HIBC Aztec Code](#hibc-aztec-code) is a variant of [Aztec Code](Aztec-Code).

Data syntax: HIBC LIC/PAS.

Standards: ANSI/HIBC Provider Applications Standard, ANSI/HIBC Supplier Labelling Standard, ANSI/HIBC Positive Identification for Patient Safety, ANSI/HIBC Syntax Standard.

#### Data and Options

* The data is the HIBC LIC or PAS data, without the leading _+_, and contains only digits, capital letters, space and `-.$/+%`.
* The HIBC _+_ character is prefixed automatically.
* The mandatory HIBC check character is automatically appended to the input, unless **validatecheck** is given.
* The **validatecheck** option takes the last character of the data to be the check character and refuses the data if it is wrong.

### HIBC Code 39

```
Data:    A999BJC5D6E71
Options: includetext
Encoder: hibccode39
```

![](images/hibccode39-1.svg)

### HIBC Code 128

```
Data:    A999BJC5D6E71
Options: includetext
Encoder: hibccode128
```

![](images/hibccode128-1.svg)

### HIBC PDF417

```
Data:    A999BJC5D6E71
Options: 
Encoder: hibcpdf417
```

![](images/hibcpdf417-1.svg)

### HIBC MicroPDF417

```
Data:    A999BJC5D6E71
Options: 
Encoder: hibcmicropdf417
```

![](images/hibcmicropdf417-1.svg)

### HIBC QR Code

```
Data:    A999BJC5D6E71
Options:
Encoder: hibcqrcode
```

![](images/hibcqrcode-1.svg)

### HIBC Data Matrix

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

### HIBC Codablock F

```
Data:    A999BJC5D6E71
Options:
Encoder: hibccodablockf
```

![](images/hibccodablockf-1.svg)

### HIBC Aztec Code

```
Data:    A999BJC5D6E71
Options:
Encoder: hibcazteccode
```

![](images/hibcazteccode-1.svg)

