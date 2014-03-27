EAN-2 is the two digit add-on code that accompanies a EAN or UPC type barcode symbol such as an [ISBN](ISBN) or [ISSN](ISSN).

Also known as: Two-Digit Add-On, Two-Digit Supplement. 

Data and Options
----------------

  * The data field must contain 2 digits.
  * The **includetext** option should normally be supplied.

Example
-------

```
0 0 moveto (05) (includetext guardwhitespace)
/ean2 /uk.co.terryburton.bwipp findresource exec
```

http://wiki.postscriptbarcode.googlecode.com/git/images/ean2-1.png
