### Flattermarken

**Flattermarken** are identification marks used in book production that facilitate the proper arrangement of bound sections by a book binder.

#### Data and Options

* The data field holds a sequence of digits, each a group of nine modules:
  * `1-9`: a single mark at that module of the group
  * `0`: the group is left blank
* The **inkspread** option can be used to adjust the width of the bars.
* If greater fidelity is required then the [raw](Raw) encoder should be used instead.

#### Examples

Marks in the first, second and fourth groups, at modules 1, 3 and 4:

```
Data:    1304
Options: inkspread=-1
Encoder: flattermarken
```

![](images/flattermarken-1.svg)
