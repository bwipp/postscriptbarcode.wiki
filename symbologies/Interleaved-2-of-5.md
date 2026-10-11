### Interleaved 2 of 5

**Interleaved 2 of 5** is a high-density numeric barcode symbology.

Also known as: ITF, Code 2 of 5 Interleaved, USD-1, USS-Interleaved 2 of 5.

Uses:

* Brazilian bank payment slips (boleto bancário), carrying the 44-digit payment code.
* Numeric identifiers on cartons and in warehousing; for the GTIN of a case, [ITF-14](ITF-14) is its GS1 form.

Variants:

* [ITF-14](ITF-14) is a variant of Interleaved 2 of 5 that should be used when encoding a fourteen-digit GTIN.
* [Deutsche Post Identcode](Deutsche-Post-Identcode) is a variant of Interleaved 2 of 5 that is used by Deutsche Post to identify parcels.
* [Deutsche Post Leitcode](Deutsche-Post-Leitcode) is a variant of Interleaved 2 of 5 that is used by Deutsche Post to carry a parcel's routing code.

Standards: ISO/IEC 16390, ANSI/AIM BC2 - USS Interleaved 2 of 5, BS EN 801.

#### Data and Options

* The data can consist of any number of digits.
* If the length of the symbol including the possible check digit would be odd then the data is prefixed by _0_.
* The **includecheck** option calculates the check digit.
* The **validatecheck** option takes the last digit of the data to be the check digit and refuses the data if it is wrong.
* The **includecheckintext** option makes the calculated checksum appear in the human readable text.

#### Examples

A basic symbol:

```
Data:    0123456789
Options:
Encoder: interleaved2of5
```

![](images/itf-1.svg)

A symbol with a check digit:

```
Data:    2401234567
Options: includecheck includetext includecheckintext
Encoder: interleaved2of5
```

![](images/itf-2.svg)
