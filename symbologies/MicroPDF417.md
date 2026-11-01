### MicroPDF417

The **MicroPDF417** barcode symbology is 2D stacked-linear barcode based on [PDF417](PDF417) that can encode any byte values.

Uses:

* Small items where a PDF417 does not fit.

Variants:

* [PDF417](PDF417) is a larger variant of the MicroPDF417 barcode.
* [HIBC MicroPDF417](HIBC-MicroPDF417) is a variant of MicroPDF417 that should be used when encoding [HIBC formatted data](HIBC-Data-Structures).

Standards: ISO/IEC 24728, AIM ISS - MicroPDF417.

#### Data and Options

* The data field can contain any byte values. The default interpretation of data by readers is in accordance with ISO/IEC 8859-1. When supported by the receiver characters from other code pages can be encoded using Extended Channel Interpretation (ECI).
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent byte value, useful for specifying unprintable characters.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^ECI000000` to `^ECI811799`: ECI indicators
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator of one letter or two digits at the start of the data, e.g. `^FNC@T...` or `^FNC@99...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position). The symbol is encoded in Code 128 emulation, which readers report as `]C2` or `]L4`. It is not available with **readerinit**, and only in the first symbol of a Structured Append sequence.
  * `^FNC1`: FNC1, a field separator after FNC1 in second position.
  * ECIs are not available with FNC1 in second position.
* Whenever the data field contains suitable input, the encoder will compress ISO/IEC 15434 structured data (internally using the 05 Macro and 06 Macro codewords), except in a Structured Append symbol or with **readerinit**.
* The **columns** and **rows** options are used to specify the size of the symbol. Valid values, as columns x rows, are:
  * _1x11_, _1x14_, _1x17_, _1x20_, _1x24_, _1x28_, _2x8_, _2x11_, _2x14_, _2x17_, _2x20_, _2x23_, _2x26_, _3x6_, _3x8_, _3x10_, _3x12_, _3x15_, _3x20_, _3x26_, _3x32_, _3x38_, _3x44_, _4x4_, _4x6_, _4x8_, _4x10_, _4x12_, _4x15_, _4x20_, _4x26_, _4x32_, _4x38_, _4x44_
* The **version** option can also be used to specify the symbol size, as `version=RxC` (rows first), for example `version=15x4`.
* If the **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data.
* The **rowmult** option is used to specify how tall each bar is, with respect to the minimum module width. The default is 2.
* The **raw** option denotes that the data field is providing the input as pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.
* The **sampos**, **samtotal** and **samid** options make the symbol one of a Structured Append sequence of 2 to 99999 symbols, which a reader reassembles into a single message. All three are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence. It is encoded as the segment count, and the last symbol of the sequence is marked as such.
  * **samid** is the file ID, which is the same in every symbol of the sequence, given as one or more groups of three digits, each from 000 to 899, for example `samid=017053`.
  * The optional fields that describe the file, such as its name, sender and time stamp, are not supported.
  * Structured Append is not available with the **raw** option or for GS1 Composite symbols.
* The **readerinit** option denotes that the symbol is used for programming the barcode reader. Every symbol of a Structured Append sequence for reader programming is given it. With the **raw** option it precedes the raw codewords, which readers dictate for programming. It is not available for GS1 Composite symbols.
* _Deprecated: Internal use._ The **cca** option identifies this symbol as a [CC-A](CC-A) 2D component of a GS1 Composite symbol.
  * Special size rules apply when the **cca** option is given, in which case the **columns** and **rows** options that are used to specify the size of the symbol must be one of:
    * _2x5_, _2x6_, _2x7_, _2x8_, _2x9_, _2x10_, _2x12_, _3x4_, _3x5_, _3x6_, _3x7_, _3x8_, _4x3_, _4x4_, _4x5_, _4x6_, _4x7_

* _Deprecated: Internal use._ The **ccb** option identifies this symbol as a [CC-B](CC-B) 2D component of a GS1 Composite symbol.

#### Examples

A basic symbol:

```
Data:    MicroPDF417
Options:
Encoder: micropdf417
```

![](images/micropdf417-1.svg)

A symbol using the parse option with fixed dimensions:

```
Data:    MicroP^068F417
Options: parse rows=15 columns=4
Encoder: micropdf417
```

![](images/micropdf417-2.svg)
