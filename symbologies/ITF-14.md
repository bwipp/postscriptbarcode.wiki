### ITF-14

**ITF-14** is an implementation of the [Interleaved 2 of 5](Interleaved-2-of-5) barcode symbology that is typically used to encode a GTIN-14, GTIN-13 or GTIN-12.

Also known as: UPC Shipping Container Symbol, SCS, UPC Case Code.

Uses:

* The GTIN of outer cases and cartons of trade items in distribution, often printed directly onto corrugated board.
* Cases of variable-measure goods in distribution, such as meat or cheese sold by weight.

Standards: ISO/IEC 16390, ANSI/AIM BC2 - USS Interleaved 2 of 5, BS EN 801, GS1 General Specifications.

#### Data and Options

* The data consists of either thirteen or fourteen digits.
* Arbitrary spacing may be placed between the digits to format the human readable text without interfering with the encoded data.
* If thirteen digits are supplied then the check digit is calculated automatically. Otherwise the provided check digit will be verified.
* A bearer frame surrounding the symbol and its quiet zones is drawn by default (**showborder**). The GS1 General Specifications require one, with a nominal thickness of 4.83 mm, when the symbol is printed using printing plates, typically directly onto corrugated board. The **borderwidth** option sets its thickness.
* The **showbearer** option draws bearer bars at the top and bottom only, in place of the frame, as allowed when the symbol is printed without printing plates.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    09528765432108
Options: includetext
Encoder: itf14
```

```
Data:    0952876543210
Options: includetext
Encoder: itf14
```

![](images/itf-14-1.svg)
