### Data Matrix

The **Data Matrix** symbology is a 2D matrix-style barcode that can encode full 256 character extended-ASCII.

Also known as: Data Matrix ECC 200, DataMatrix.

Uses:

* Marking small parts and electronic components, and direct part marking.
* Mobile airline boarding passes (IATA Bar Coded Boarding Pass).
* Unit packets and aggregated packaging of tobacco products under EU traceability Regulation (EU) 2018/574.
* US military part marking under the Department of Defense IUID rules (MIL-STD-130), carrying an ISO/IEC 15434 message.
* German pharmacy packs under securPharm in the IFA format, carrying the PPN in an ISO/IEC 15434 message.
* Electronic component reel and bag labels (ECIA EIGP 114).
* Postage printed by franking machines, online and on stamps, such as Deutsche Post's Matrixcode.
* Blood, tissue and cell products labelled to ISBT 128.
* Automotive transport labels (Global Transport Label: Odette, AIAG B-16, VDA 4994).
* Aircraft parts, marked to ATA Spec 2000 Chapter 9 (SAE AS9132).
* Back-surface marking of silicon wafers (SEMI T7).

Variants:

* [Data Matrix Rectangular](Data-Matrix-Rectangular) is a variant of Data Matrix that uses rectangular symbols.
* [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension) is a variant of Data Matrix Rectangular that provides a greater range of symbol dimensions.
* [GS1 DataMatrix](GS1-DataMatrix) is a variant of Data Matrix that should be used when encoding data that is in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* [GS1 Digital Link Data Matrix](GS1-Digital-Link-Data-Matrix) is a variant of Data Matrix that should be used when encoding a GS1 Digital Link URI.
* [HIBC Data Matrix](HIBC-Data-Matrix) is a variant of Data Matrix that should be used when encoding [HIBC formatted data](HIBC-Data-Structures).
* [Royal Mail Mailmark](Mailmark) is a variant of Data Matrix that is used by the Royal Mail postal service on letters and other small mailpieces.
* [PPN-Code](PPN-Code) is a variant of Data Matrix that carries the Pharmacy Product Number and pack data of pharmaceutical packs.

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
* The **readerinit** option denotes that the symbol is used for programming the barcode reader, by placing the Reader Programming codeword (`^PROG`) at the start of the data. With the **raw** option it precedes the raw codewords. It is not available with FNC1 in first or second position, nor with Structured Append.
* The encoder compresses ISO/IEC 15434 messages in Format 05 or 06, except in a Structured Append symbol.
* The **sampos**, **samtotal** and **samid** options make the symbol one of a Structured Append sequence of 2 to 16 symbols, which a reader reassembles into a single message. All three are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence.
  * **samid** is the file identification, from 1 to 64516, and is the same in every symbol of the sequence. It distinguishes the symbols of one message from those of another.
  * An FNC1 at the start of the first symbol selects GS1 mode for the whole message. At the start of a later symbol it is a field separator.
  * FNC1 in second position is only available in the first symbol.
  * Structured Append is not available with the **raw** option or reader programming, nor for GS1 DataMatrix, GS1 Digital Link Data Matrix, Royal Mail Mailmark or PPN-Code symbols.
* When the **dotty** option is specified the modules are rendered as dots rather than squares. The dot radius can be adjusted using the **inkspread** option.
* The **columns** and **rows** options are used to specify the size of the symbol.
* The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are _10x10_, _12x12_, _14x14_, _16x16_, _18x18_, _20x20_, _22x22_, _24x24_, _26x26_, _32x32_, _36x36_, _40x40_, _44x44_, _48x48_, _52x52_, _64x64_, _72x72_, _80x80_, _88x88_, _96x96_, _104x104_, _120x120_, _132x132_, _144x144_
* If **columns**, **rows** and **version** are unspecified the encoder will default to creating the smallest symbol that holds the data.
* The **iso144** option places the error correction codewords of a 144x144 symbol in the order given by the ISO/IEC standard. By default they are placed in the rotated order that readers have long expected, since many readers cannot decode a 144x144 symbol in the standard order.
* The **c40headerlength** option specifies the number of leading characters in the data field that must be stored using C40 encodation.
* The **raw** option denotes that the data field is providing the input as pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.
* _Deprecated_: The **format** option is used to specify the shape of the symbol, either:
  * `square` (default)
  * `rectangle`: Consider [Data Matrix Rectangular](Data-Matrix-Rectangular) for rectangular symbols.
* _Deprecated: Consider [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension)._ The **dmre** option enables Data Matrix Rectangular Extension symbols based on the ISO/IEC standard, which increases the number of rectangular symbol sizes available.

#### Examples

Identical symbols, automatically sized, the latter showing use of the parse option:

```
Data:    This is Data Matrix
Options: 
Encoder: datamatrix
```

```
Data:    This is ^068ata Matrix
Options: parse
Encoder: datamatrix
```

![](images/datamatrix-1.svg)

Identical symbols with a fixed size:

```
Data:    Fixed size
Options: version=48x48
Encoder: datamatrix
```

```
Data:    Fixed size
Options: rows=48 columns=48
Encoder: datamatrix
```

![](images/datamatrix-2.svg)

An advanced use containing "hidden data" in the padding codewords as used by some non-standard, "high-security" applications. The technique works by filling the symbol using raw codewords formed from the standard data immediately followed by the non-standard padding data beginning with `^129`:

```
Data:    ^066^067^068^142^052^129^161^056^206^101^251^147
Options: version=16x16 raw
Encoder: datamatrix
```
