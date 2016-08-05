guardwhitespace
---------------

guardwidth
----------

guardheight
-----------

Display white space guards of the specified width and height, in points.

### Note

  * Usually the encoder specific default value of **guardwidth** and **guardheight** are sufficient.

### Example

ISBN-13 with tiny white space guard:

```
Data:    978-1-873671-00
Options: includetext guardwhitespace guardwidth=3 guardheight=3
Encoder: isbn
```

![](images/optguardsize.png)

guardleftpos
------------

guardrightpos
-------------

guardleftypos
-------------

guardrightypos
--------------

Amount of white space to guard to left and right of the symbol and vertical position of the guard symbols, in points.

### Note

  * The encoder specific default value of each of these parameters is normally sufficient.

### Example

EAN-8 with very mangled white space guards:

```
Data:    01335583
Options: includetext guardwhitespace guardleftpos=14 guardrightpos=7 guardleftypos=15 guardrightypos=4
Encoder: ean8
```

![](images/optguardpos.png)

