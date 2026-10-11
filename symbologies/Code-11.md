### Code 11

**Code 11** is a linear, discrete, non-self-checking, bidirectional, numeric barcode symbology that is primarily used for labelling telecommunication equipment.

Also known as: USD-8.

Uses:

* Labelling telecommunications equipment.

#### Data and Options

* The data consists of digits and the dash character _-_.
* The **includecheck** option calculates the check digits.
* For fewer than 10 data characters a single check digit is used.
* For 10 or more data characters two check digits are used.
* The **validatecheck** option takes the last digit of the data (the last two digits when the data is twelve or more characters long) to be the check digits and refuses the data if they are wrong.
* The **includecheckintext** option makes the calculated check digits appear in the human readable text.

#### Examples

A symbol with check digits:

```
Data:    0123456789
Options: includecheck includetext includecheckintext
Encoder: code11
```

![](images/code11-1.svg)
