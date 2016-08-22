## Symbol Dimensions

### height

Height of longest bar, in inches.

#### Example

A 1/2 inch tall EAN-13:

```
Data:    977147396801
Options: includetext height=0.5
Encoder: ean13
```

![](images/optheight.png)

### width

Stretch the symbol to precisely this width, in inches.

#### Notes

  * This parameter literally stretches the symbol and text to the desired width which will may distort the human readable text.
  * For information about resizing symbols read the article on [resizing symbols](Resizing-Symbols).

#### Example

A 2 inch wide Code 93 symbol:

```
Data:    TERRY
Options: width=2
Encoder: code93
```

![](images/optwidth.png)

