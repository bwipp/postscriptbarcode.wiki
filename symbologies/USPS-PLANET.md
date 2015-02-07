USPS PLANET
-----------

The **USPS PLANET** barcode symbology is used by the US Postal service to encode the ZIP code information on letter mail.

### Data and Options

  * The data field contains eleven or thirteen digits, without dashes.
  * The mandatory checksum is calculated automatically and must not be included in the data field.

### Example

```
0 0 moveto (01234567890) ()
/planet /uk.co.terryburton.bwipp findresource
```

![](images/planet-1.png)
