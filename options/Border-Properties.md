## Border Properties

### showborder

Display a border around the graphical (non-text) components of the symbol, e.g. bar/space array, matrix, composite separator. By default the border will designate the symbol's quiet zone.

#### Example

Display a customised border around this Codabar symbol:

```
Data:    A3+14-63B
Options: includetext showborder borderwidth=2 borderbottom=8
Encoder: rationalizedCodabar
```

![](images/optborder.png)

### borderwidth

Width of the border, in points.

### borderleft

Gap between the left edge of the border and the symbol, in points.

### borderright

Gap between the right edge of the border and the symbol, in points.

### bordertop

Gap between the top edge of the border and the symbol, in points.

### borderbottom

Gap between the bottom edge of the border and the symbol, in points.