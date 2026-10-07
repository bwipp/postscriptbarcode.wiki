### Code 25

**Code 2 of 5** is a simple low density numeric barcode symbology.

Also known as: Code 25, Industrial 2 of 5, Standard 2 of 5.

Variants:

* [IATA 2 of 5](IATA-2-of-5), Computer Identics 2 of 5.
* [Datalogic 2 of 5](Datalogic-2-of-5).
* [Matrix 2 of 5](Matrix-2-of-5).
* [COOP 2 of 5](COOP-2-of-5).


#### Data and Options

* The data consists of any number of digits.
* The **includecheck** option calculates the check digit.
* _Deprecated_: The **version** option determines which variant to use:
  * `version=industrial` (default) - Industrial 2 of 5.
  * `version=iata` - _Deprecated: Use [IATA 2 of 5](IATA-2-of-5)_
  * `version=datalogic` - _Deprecated: Use [Datalogic 2 of 5](Datalogic-2-of-5)_
  * `version=matrix` - _Deprecated: Use [Matrix 2 of 5](Matrix-2-of-5)_
  * `version=coop` - _Deprecated: Use [COOP 2 of 5](COOP-2-of-5)_

#### Examples

A basic symbol:

```
Data:    01234567
Options:
Encoder: code2of5
```

![](images/code25-1.svg)

Industrial 2 of 5 with a check digit, using the dedicated encoder:

```
Data:    01234567
Options: includetext includecheck includecheckintext
Encoder: industrial2of5
```

![](images/industrial2of5.svg)

