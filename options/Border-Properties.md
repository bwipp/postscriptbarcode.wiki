## Border Properties

### showborder

Display a border around the graphical (non-text) components of the symbol, e.g. bar/space array, matrix, composite separator. By default the border (and any background) will designate the symbol's quiet zone.

#### Example

Display a customised border around this Codabar symbol:

```
Data:    A3+14-63B
Options: includetext showborder borderwidth=2 borderbottom=8
Encoder: rationalizedCodabar
```

![](images/optborder.svg)

### showbearer

Display bearer bars above and below the graphical (non-text) components of the symbol, e.g. bar/space array, matrix, composite separator. By default the bearer bars will designate the symbol's quiet zone.

#### Example

Interleaved 2 of 5 with bearer bars:

```
Data:    24012345678905
Options: includetext showbearer borderwidth=3
Encoder: interleaved2of5
```

![](images/optshowbearer.svg)

### borderwidth

Width of the border/bearers, in points.

### borderleft

Custom gap between the left edge of the symbol and the border or bearer bars, in points.

#### Example

```
Data:    Border
Options: showborder borderwidth=1 borderleft=10
Encoder: datamatrix
```

![](images/optborderleft.svg)

### borderright

Custom gap between the right edge of the symbol and the border or bearer bars, in points.

#### Example

```
Data:    Border
Options: showborder borderwidth=1 borderright=10
Encoder: datamatrix
```

![](images/optborderright.svg)

### bordertop

Custom gap between the top edge of the symbol and the border or bearer bar, in points.

#### Example

```
Data:    Border
Options: showborder borderwidth=1 bordertop=10
Encoder: datamatrix
```

![](images/optbordertop.svg)

### borderbottom

Custom gap between the bottom edge of the symbol and the border or bearer bar, in points.

#### Example

```
Data:    Border
Options: showborder borderwidth=1 borderbottom=10
Encoder: datamatrix
```

![](images/optborderbottom.svg)