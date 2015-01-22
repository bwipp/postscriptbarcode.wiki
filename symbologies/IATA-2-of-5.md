**IATA 2 of 5** is a variant of the [Code 2 of 5](Code-25) barcode symbology.

Also known as: Computer Identics 2 of 5.

Variants:

  * [Industrial 2 of 5](Code-25), Standard 2 of 5.
  * [IATA 2 of 5](IATA-2-of-5), Computer Identics 2 of 5.
  * [Datalogic 2 of 5](Datalogic-2-of-5).
  * [Matrix 2 of 5](Matrix-2-of-5).
  * [COOP 2 of 5](COOP-2-of-5).

Data and Options
----------------

  * The data consists of any number of digits.
  * The **includecheck** option calculates the check digit.

Examples

```
0 0 moveto (01234567) (includetext includecheck includecheckintext)
/iata2of5 /uk.co.terryburton.bwipp findresource exec
```

![](images/code25-2.png)
