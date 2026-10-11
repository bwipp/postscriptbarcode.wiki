### DAFT

**DAFT** is an encoder for directly specifying the sequence of descender, ascender, full-height and tracker bars of a custom 4 state barcode symbol.

#### Data and Options

* The data field contains a sequence of the characters `D`, `A`, `F` or `T` to denote the descender, ascender, full-height and tracker bars of a custom 4 state symbol.

#### Examples

A custom 4-state symbol:

```
Data:    FATDAFTDAD
Options:
Encoder: daft
```

![](images/daft-1.svg)
