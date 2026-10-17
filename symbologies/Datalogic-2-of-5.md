### Datalogic 2 of 5

**Datalogic 2 of 5** is a variant of the [Code 2 of 5](Code-25) barcode symbology.

Uses:

* Mail processing by China Post, on domestic registered and express items.

Variants:

* [Industrial 2 of 5](Code-25), Standard 2 of 5.
* [IATA 2 of 5](IATA-2-of-5), Computer Identics 2 of 5.
* [Matrix 2 of 5](Matrix-2-of-5).
* [COOP 2 of 5](COOP-2-of-5), NEC 2 of 5.

#### Data and Options

* The data consists of any number of digits.
* The **includecheck** option calculates the check digit.
* The **validatecheck** option takes the last digit of the data to be the check digit and refuses the data if it is wrong.
* The **includecheckintext** option makes the calculated check digit appear in the human readable text.

#### Examples

A symbol with a check digit:

```
Data:    01234567
Options: includetext includecheck includecheckintext
Encoder: datalogic2of5
```

![](images/datalogic2of5.svg)
