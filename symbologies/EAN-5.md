**EAN-5** is the five digit add-on code that accompanies an EAN or UPC type barcode symbol such as an [ISBN](ISBN) or [ISSN](ISSN).

Also known as: Five-Digit Add-On, Five-Digit Supplement, UPC-5

Data and Options
----------------

  * The data field must contain 5 digits.
  * The **includetext** option should normally be supplied.

Example
-------

```
0 0 moveto (90200) (includetext guardwhitespace)
/ean5 /uk.co.terryburton.bwipp findresource exec
```

![](images/ean5-1.png)
