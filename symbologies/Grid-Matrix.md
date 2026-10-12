### Grid Matrix

The **Grid Matrix** symbology is a 2D matrix-style barcode symbology that can encode full 256 character extended-ASCII, with a compact encodation of Chinese characters.

Standards: AIM ISS - Grid Matrix (AIMD014), GB/T 27766.

#### Data and Options

* The data field can contain any extended ASCII data. The default interpretation of data by readers is in accordance with GB 2312, in its EUC-CN form that includes ASCII. When supported by the receiver characters from other code pages can be encoded using Extended Channel Interpretation (ECI), for example `^ECI000003` for ISO/IEC 8859-1.
* Data containing the two-byte EUC-CN form of GB 2312 characters is encoded compactly.
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^FNC1`: FNC1
  * `^ECI000000` to `^ECI811799`: ECI indicators
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator of one letter or two digits at the start of the data, e.g. `^FNC@T...` or `^FNC@99...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position).
  * An FNC1 before any data, or FNC1 in second position, selects FNC1 mode, in which any further FNC1 is a field separator. Without FNC1 mode an FNC1 after data cannot be encoded.
  * ECIs are not available with FNC1 in first or second position.
* The **eclevel** option is used to specify the error correction level, which reserves a proportion of the codewords for error correction:
  * `eclevel=1` - 10%
  * `eclevel=2` - 20%
  * `eclevel=3` - 30%
  * `eclevel=4` - 40%
  * `eclevel=5` - 50%
  * `eclevel=loose` - the minimum recommended level of the size of symbol: 4 for version 1, 2 for version 2 and 1 for larger symbols. This gives the greatest capacity.
  * If unspecified the level is the recommended level of the size of symbol: 5 for version 1, 4 for versions 2 and 3, and 3 for larger symbols.
  * Level 1 is not available in version 1 symbols.
* The **fixedeclevel** option will prevent the error correction level from being opportunistically raised when a better fit to the current matrix is possible.
* The **version** option is used to specify the size of the symbol, 1 to 13, which is 18x18 to 162x162 modules.
* If unspecified the encoder will select the version of the symbol that is the minimum size to represent the given data at the selected error correction level.
* The **readerinit** option denotes that the symbol is used for programming the barcode reader. It is not available with FNC1 in first or second position.
* The **sampos** and **samtotal** options make the symbol one of a Structured Append sequence of 2 to 16 symbols, which a reader reassembles into a single message. Both are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence.
  * **samid** is a file signature from 0 to 255, the same in every symbol of the sequence, which keeps the symbols of different sequences apart. The default is 0.
  * FNC1 in first or second position, and **readerinit**, are only available in the first symbol of a sequence.

#### Examples

A symbol with the default error correction level:

```
Data:    Real knowledge is to know the extent of one's ignorance.
Options:
Encoder: gridmatrix
```

![](images/gridmatrix-1.svg)

The Chinese characters for "Welcome", given as their GB 2312 bytes:

```
Data:    ^187^182^211^173^185^226^193^217
Options: parse
Encoder: gridmatrix
```

![](images/gridmatrix-2.svg)

UTF-8 text declared by ECI 26, with maximum error correction:

```
Data:    ^ECI000026Cr^195^168me br^195^187l^195^169e
Options: parse parsefnc eclevel=5
Encoder: gridmatrix
```

![](images/gridmatrix-3.svg)

The first of a Structured Append sequence of two symbols that together carry the opening of Moby-Dick:

```
Data:    Call me Ishmael. Some years ago - never mind how long precisely -
Options: sampos=1 samtotal=2 samid=42
Encoder: gridmatrix
```

![](images/gridmatrix-4.svg)
