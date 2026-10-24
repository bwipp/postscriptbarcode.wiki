### LOGMARS

**LOGMARS** (Logistics Applications of Automated Marking and Reading Symbols) is the use of [Code 39](Code-39) by the US Department of Defense for marking unit packs, outer containers and documents.

Uses:

* US Department of Defense marking of unit packs, outer containers and documents.

Standards: MIL-STD-1189B Standard Department of Defense Bar Code Symbology.

#### Data and Options

* The data field can contain the characters of [Code 39](Code-39): digits, upper case letters, space and `-`, `.`, `$`, `/`, `+`, `%`, up to 30 characters including any check character. The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* The human readable text omits the start and stop characters, as the standard requires.
* The **includecheck** option adds the optional modulo 43 check character. The other options of [Code 39](Code-39) are available.
* The X-dimension of the standard for general applications is from 0.190mm to 0.508mm. Under the physical specification options the minimum height is that of the density of the X-dimension: 6.35mm from 6.5 characters per inch, 9.53mm from 3.0, and 19.05mm below.

#### Examples

```
Data:    BOX 42 OF 100
Options: includetext
Encoder: logmars
```

![](images/logmars-1.svg)
