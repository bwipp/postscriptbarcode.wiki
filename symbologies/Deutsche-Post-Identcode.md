### Deutsche Post Identcode

**Deutsche Post Identcode** is an implementation of the [Interleaved 2 of 5](Interleaved-2-of-5) barcode symbology that is used by Deutsche Post to identify parcels for tracking.

Also known as: DHL Identcode.

Uses:

* Deutsche Post (DHL) parcels: the parcel's identification for tracking.

Standards: Deutsche Post AG Identcode.

#### Data and Options

* The data consists of a consecutive string of eleven or twelve digits consisting of:
  * Two-digit primary distribution centre identifier
  * Three-digit customer identifier
  * Six-digit mail piece identifier
  * One-digit check digit (may be omitted)
* If eleven digits are supplied then the check digit is calculated automatically. Otherwise the provided check digit will be verified.

#### Examples

Identical symbols, input provided with and without a check digit:

```
Data:    563102430313
Options: includetext
Encoder: identcode
```

```
Data:    56310243031
Options: includetext
Encoder: identcode
```

![](images/identcode-1.svg)
