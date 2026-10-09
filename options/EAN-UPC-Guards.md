## EAN-UPC Guards

These options control the whitespace guards (quiet zone indicators) for EAN/UPC barcodes.

### guardwhitespace

Display whitespace guards: a `<` at the left and a `>` at the right of the symbol, in its quiet zones, marking how far the light margins must extend. They help keep text and graphics clear of the quiet zones, which scanners need.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace
Encoder: ean8
```

![](images/optguardwhitespace.svg)

### guardwidth

Width of the whitespace guards, in points.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardwidth=0
Encoder: ean8
```

![](images/optguardwidth.svg)

### guardheight

Height of the whitespace guards, in points.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardheight=15
Encoder: ean8
```

![](images/optguardheight.svg)

### guardleftpos

Override the default horizontal position of the left whitespace guard.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardleftpos=10
Encoder: ean8
```

![](images/optguardleftpos.svg)

### guardrightpos

Override the default horizontal position of the right whitespace guard.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardrightpos=10
Encoder: ean8
```

![](images/optguardrightpos.svg)

### guardleftypos

Override the default vertical position of the left whitespace guard.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardleftypos=20
Encoder: ean8
```

![](images/optguardleftypos.svg)

### guardrightypos

Override the default vertical position of the right whitespace guard.

#### Example

```
Data:    95200002
Options: includetext guardwhitespace guardrightypos=20
Encoder: ean8
```

![](images/optguardrightypos.svg)

### guarddescent

The distance that the guard bars extend below the data bars, in multiples of the X-dimension. Default is 5.

#### Example

```
Data:    9780123456786
Options: includetext guarddescent=10
Encoder: ean13
```

![](images/optguarddescent.svg)
