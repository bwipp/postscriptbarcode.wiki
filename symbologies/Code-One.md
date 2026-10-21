### Code One

**Code One** was the earliest public domain 2D matrix-style barcode. It can encode full 256 character extended-ASCII.

Also known as: Code 1, Code 1S.

Standards: AIM USS - Code One.

#### Data and Options

* The data field can consist of any extended ASCII data for _standard_ and _T-type_ symbols. The default interpretation of data by readers is in accordance with ISO/IEC 8859-1. When supported by the receiver, characters from other code pages can be encoded using Extended Channel Interpretation (ECI).
* Note: _S-type_ symbols are special in that they represent a numeric value so may only contain digits.
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters, e.g. `^029` for _GS_, etc.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^FNC1`: FNC1
  * `^FNC3`: FNC3
  * `^ECI000000` to `^ECI999999`: ECI indicators
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator of one letter or two digits at the start of the data, e.g. `^FNC@T...` or `^FNC@99...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position).
  * ECIs are not available with FNC1 in first or second position.
* The **readerinit** option denotes that the symbol is used for programming the barcode reader, by placing _FNC3_ at the start of the data. It is not available for _S-type_ symbols, with FNC1 in first or second position, nor with Structured Append.
* The **version** option is used to specify the size and type of the symbol:
  * `version=A` to `version=H` - for standard format symbols (default automatic selection)
  * `version=T-16`, `version=T-32`, `version=T-48` - _T-type_ symbols, 16 modules high
  * `version=S-10`, `version=S-20`, `version=S-30` - _S-type_ symbols, 8 modules high, which encode only digits
  * `version=T` and `version=S` - the smallest _T-type_ or _S-type_ symbol that holds the data
* The **sampos** and **samtotal** options make the symbol one of a Structured Append sequence of 2 to 128 symbols, which a reader reassembles into a single message. Both are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence. Up to 15 symbols are encoded in Group mode, and more in Extended Group mode.
  * Structured Append is not available for S-Type symbols, with FNC1 in first or second position or with reader programming (FNC3).

#### Examples

A standard symbol, automatically sized:

```
Data:    Code One
Options:
Encoder: codeone
```

![](images/codeone-1.svg)

A version C standard symbol:

```
Data:    Code One
Options: version=C
Encoder: codeone
```

![](images/codeone-2.svg)

A T-type symbol:

```
Data:    Code One
Options: version=T-32
Encoder: codeone
```

![](images/codeone-3.svg)

An S-type symbol encoding numeric data:

```
Data:    406990
Options: version=S-10
Encoder: codeone
```

![](images/codeone-4.svg)
