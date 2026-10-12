### Data Matrix Rectangular Extension

The **Data Matrix Rectangular Extension** symbology is an enhancement to [Data Matrix Rectangular](Data-Matrix-Rectangular) that provides a greater range of symbol dimensions.

Also known as: DMRE.

Uses:

* Marking narrow areas with more data than a rectangular Data Matrix holds, where the readers support DMRE (ISO/IEC 21471).

Variants:

* [Data Matrix](Data-Matrix) is the standard square variant of the symbology.
* [Data Matrix Rectangular](Data-Matrix-Rectangular) is the original rectangular variant of Data Matrix that provides a limited range of symbol dimensions.

Standards: ISO/IEC 21471.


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
* The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are _8x18_, _8x32_, _8x48_, _8x64_, _8x80_, _8x96_, _8x120_, _8x144_, _12x26_, _12x36_, _12x64_, _12x88_, _16x36_, _16x48_, _16x64_, _20x36_, _20x44_, _20x64_, _22x48_, _24x48_, _24x64_, _26x40_, _26x48_, _26x64_.
* If **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data.
* The **c40headerlength** option specifies the number of leading characters in the data field that must be stored using C40 encodation.
* The **raw** option denotes that the data field is providing the input as pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.

#### Examples

A DMRE symbol with a fixed size:

```
Data:    1234
Options: version=8x80
Encoder: datamatrixrectangularextension
```

![](images/datamatrix-4.svg)
