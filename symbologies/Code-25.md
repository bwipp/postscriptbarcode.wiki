Code 2 of 5
-----------

**Code 2 of 5** is a simple low density numeric barcode symbology.

Also known as: Code 25, Industrial 2 of 5, Standard 2 of 5

Variants:

  * [Industrial 2 of 5](Code-25), Standard 2 of 5.
  * [IATA 2 of 5](IATA-2-of-5), Computer Identics 2 of 5.
  * [Datalogic 2 of 5](Datalogic-2-of-5).
  * [Matrix 2 of 5](Matrix-2-of-5).
  * [COOP 2 of 5](COOP-2-of-5).


### Data and Options

  * The data consists of any number of digits.
  * The **includecheck** option calculates the check digit.
  * The **version** option determines which variant to use:
    * `version=industrial` (default) - Industrial 2 of 5.
    * `version=iata` - _Deprecated: Use [IATA 2 of 5](IATA-2-of-5)_
    * `version=datalogic` - _Deprecated: Use [Datalogic 2 of 5](Datalogic-2-of-5)_
    * `version=matrix` - _Deprecated: Use [Matrix 2 of 5](Matrix-2-of-5)_
    * `version=coop` - _Deprecated: Use [COOP 2 of 5](COOP-2-of-5)_

### Examples

```
0 0 moveto (01234567) ()
/code2of5 /uk.co.terryburton.bwipp findresource exec
```

![](images/code25-1.png)

