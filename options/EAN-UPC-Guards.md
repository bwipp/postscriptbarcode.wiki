## EAN-UPC Guards

These options control the whitespace guards (quiet zone indicators) for EAN/UPC barcodes.

### guardwhitespace

Display whitespace guards.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace
Encoder: ean13
```

![](images/optguardwhitespace.svg)

### guardwidth

Width of the whitespace guards, in points.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardwidth=6
Encoder: ean13
```

![](images/optguardwidth.svg)

### guardheight

Height of the whitespace guards, in points.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardheight=15
Encoder: ean13
```

![](images/optguardheight.svg)

### guardleftpos

Override the default horizontal position of the left whitespace guard.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardleftpos=10
Encoder: ean13
```

![](images/optguardleftpos.svg)

### guardrightpos

Override the default horizontal position of the right whitespace guard.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardrightpos=10
Encoder: ean13
```

![](images/optguardrightpos.svg)

### guardleftypos

Override the default vertical position of the left whitespace guard.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardleftypos=20
Encoder: ean13
```

![](images/optguardleftypos.svg)

### guardrightypos

Override the default vertical position of the right whitespace guard.

#### Example

```
Data:    5012345678900
Options: includetext guardwhitespace guardrightypos=20
Encoder: ean13
```

![](images/optguardrightypos.svg)
