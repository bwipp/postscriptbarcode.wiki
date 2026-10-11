### Raw

The **raw** encoder is used for directly specifying the space/bar succession of a custom barcode symbol.

#### Data and Options

* The data field contains an alternating sequence of widths (1 to 9) for the bars and spaces of a custom symbol, starting with a bar, in modules.

#### Examples

A custom barcode specifying bar/space widths directly:

```
Data:    331132131313411122131311333213114131131221323
Options: height=0.5
Encoder: raw
```

![](images/raw-1.svg)
