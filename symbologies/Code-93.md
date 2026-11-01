### Code 93

**Code 93** is a continuous, variable length, self-checking barcode symbology.

Also known as: USD-7, USS-93.

Uses:

* Supplementary delivery information on Canada Post items.

Variants:

* [Code 93 Extended](Code-93-Extended) is a variant of Code 93 that can be used to encode full 128 character ASCII with the use of special shift character combinations.
* [Code 93i](Code-93i) extends Code 93 with compaction modes, ECIs and error correction.

Standards: ANSI/AIM BC5 - USS Code 93.

#### Data and Options

* The data field can hold any of the following:
  * Numbers 0-9
  * Capital letters A-Z
  * Symbols `-.$/+%` and _space_
* The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* The **includecheck** option calculates the two check digits.
* The **validatecheck** option takes the last two characters of the data to be the check characters C and K and refuses the data if they are wrong. A check character that is a shift character is given as `^SFT$`, `^SFT%`, `^SFT/` or `^SFT+` with **parsefnc**.
* _Deprecated: For internal use._ The **parsefnc** option allows the special shift characters to be supplied as escape sequences:
  * `^SFT$`: ($)
  * `^SFT%`: (%)
  * `^SFT/`: (/)
  * `^SFT+`: (+)

#### Examples

A basic symbol:

```
Data:    CODE93
Options: includecheck
Encoder: code93
```

![](images/code93-1.svg)

A symbol including a special shift combination `(/)A` representing _!_:

```
Data:    CODE93^SFT/A
Options: parsefnc includecheck
Encoder: code93
```

![](images/code93-2.svg)
