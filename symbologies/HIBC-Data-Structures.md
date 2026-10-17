### HIBC Data Structures

The HIBC symbologies, [HIBC Code 39](HIBC-Code-39), [HIBC Code 128](HIBC-Code-128), [HIBC PDF417](HIBC-PDF417), [HIBC MicroPDF417](HIBC-MicroPDF417), [HIBC QR Code](HIBC-QR-Code), [HIBC Data Matrix](HIBC-Data-Matrix), [HIBC Codablock F](HIBC-Codablock-F) and [HIBC Aztec Code](HIBC-Aztec-Code), carry data in the data structures of the HIBC Supplier Labeling Standard (SLS), which identifies products by the Labeler Identification Code (LIC) of their supplier, or of the HIBC Provider Applications Standard (PAS), which identifies patients, records and items within healthcare provider facilities.

The data is given without the leading _+_ and the check character, which the encoders add. They are shown in the examples below.

#### Supplier Labeling Standard

Primary data identifies the product. It consists of a four-character LIC beginning with a letter, a product or catalogue number of 1 to 18 digits or capital letters, and a unit of measure digit:

```
+A999123457
```

Secondary data carries the expiry date and the lot or serial number. It begins with one of:

* A five-digit Julian date, _YYJJJ_, optionally followed by a lot number of up to 13 characters.
* `$` followed by a lot number.
* `$+` followed by a serial number.
* `$$`, for a lot number, or `$$+`, for a serial number, followed by a format digit:
  * _0_ or _1_ is the first digit of the date _MMYY_.
  * _2_, _3_, _4_, _5_ and _6_ are followed by the date _MMDDYY_, _YYMMDD_, _YYMMDDHH_, _YYJJJ_ and _YYJJJHH_ respectively.
  * _7_ indicates no date.
  * _8_ and _9_ are followed by a quantity of two and five digits respectively, and then optionally by one of the date formats.

A lot or serial number of up to 18 digits, capital letters, `-` and `.` follows. Secondary data in a symbol of its own ends with a link character, the check character of the primary data:

```
+$$3270630LOT427C
```

Primary and secondary data combined in one symbol are separated by `/`, without the _+_ of the secondary data or the link character:

```
+A99912345/$$3270630LOT42B
```

Supplemental data fields follow the secondary data, each introduced by `/` and a Data Identifier:

* _16D_ is the date of manufacture, _YYYYMMDD_.
* _14D_ is the expiry date, _YYYYMMDD_.
* _S_ is a serial number of up to 18 characters.
* _Q_ is a quantity of up to five digits, and must be the last field.

```
+A99912345/$$7LOT42/16D20260115/SSN1001N
```

#### Provider Applications Standard

PAS data begins with `/` and a flag indicating where the data is located, _A_ to _L_, or _Z_ for a data structure that does not conform to the PAS. One or more fields follow, separated by `/`, each a flag indicating what the data is, _A_ to _V_, _X_ or _Z_, followed by 1 to 15 digits or capital letters. Fields with flag _A_ are an LIC, fields with flag _M_ are a date and time, _YYYJJJ_ optionally followed by _HHMM_ and then _G_ for GMT, fields with flag _U_ are a nine-character Health Industry Number, and the data of fields with flag _Z_ is user defined:

```
+/AC4417PQ/V202601150
```

#### HIBC Data Structure Linting

The input is checked against the data structures of the SLS and the PAS, including the validity of dates and times, unless the **dontlint** option is given. Reserved flags, unknown Data Identifiers and the split data structures of the PAS are refused. The standards are provided by the [Health Industry Business Communications Council](https://www.hibcc.org/udi-labeling-standards/barcode-standards/).
