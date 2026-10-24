### Code 11

**Code 11** is a linear, discrete, non-self-checking, bidirectional, numeric barcode symbology that is primarily used for labelling telecommunication equipment.

Also known as: USD-8.

Uses:

* Labelling telecommunications equipment.

#### Data and Options

* The data consists of digits and the dash character _-_. The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* The **includecheck** option calculates the check digits.
* The **numcheckdigits** option sets the number of check digits: `numcheckdigits=2` (default) for the two check digits that Code 11 is designed to use, or `numcheckdigits=1` for a single check digit, which some readers accept for data of up to 10 characters.
* The **validatecheck** option takes the last **numcheckdigits** characters of the data to be the check digits and refuses the data if they are wrong.
* The **includecheckintext** option makes the calculated check digits appear in the human readable text.

#### Examples

A symbol with check digits:

```
Data:    0123456789
Options: includecheck includetext includecheckintext
Encoder: code11
```

![](images/code11-1.svg)
