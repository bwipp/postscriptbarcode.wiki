### Data Matrix Rectangular

The **Data Matrix Rectangular** symbology is a rectangular variant of [Data Matrix](Data-Matrix).

Uses:

* Marking narrow areas, such as the edge of a part or a narrow label.

Variants:

* [Data Matrix](Data-Matrix) is the standard square variant of the symbology.
* [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension) is a variant of Data Matrix Rectangular that provides a greater range of symbol dimensions.

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix.


#### Data and Options

* The data field can contain any extended ASCII data. The default interpretation of data by readers is in accordance with ISO/IEC 8859-1. When supported by the receiver, characters from other code pages can be encoded using Extended Channel Interpretation (ECI).
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value. This is useful for specifying unprintable characters.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^FNC1`: FNC1. _Recommendation: Consider [GS1 DataMatrix](GS1-DataMatrix) for encoding GS1 AI syntax data._
  * `^PROG`: PROG - Reader programming
  * `^ECI000000` to `^ECI999999`: ECI indicators
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator of one letter or two digits at the start of the data, e.g. `^FNC@T...` or `^FNC@99...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position).
  * ECIs are not available with FNC1 in first or second position.
* The encoder compresses ISO/IEC 15434 messages in Format 05 or 06, except in a Structured Append symbol.
* The **sampos**, **samtotal** and **samid** options make the symbol one of a Structured Append sequence of 2 to 16 symbols, which a reader reassembles into a single message. All three are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence.
  * **samid** is the file identification, from 1 to 64516, and is the same in every symbol of the sequence. It distinguishes the symbols of one message from those of another.
  * An FNC1 at the start of the first symbol selects GS1 mode for the whole message. At the start of a later symbol it is a field separator.
  * FNC1 in second position is only available in the first symbol.
  * Structured Append is not available with the **raw** option or reader programming, nor for GS1 DataMatrix, GS1 Digital Link Data Matrix or Royal Mail Mailmark symbols.
* When the **dotty** option is specified the modules are rendered as dots rather than squares. The dot radius can be adjusted using the **inkspread** option.
* The **columns** and **rows** options are used to specify the size of the symbol.
* The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_.
* If **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data.
* The **c40headerlength** option specifies the number of leading characters in the data field that must be stored using C40 encodation.
* The **raw** option denotes that the data field is providing the input as pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.
* _Deprecated: Consider [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension)._ The **dmre** option enables Data Matrix Rectangular Extension symbols based on the ISO/IEC standard, which increases the number of rectangular symbol sizes available.

#### Examples

A rectangular symbol with a fixed size:

```
Data:    Rectangular
Options: version=16x48
Encoder: datamatrixrectangular
```

![](images/datamatrix-3.svg)
