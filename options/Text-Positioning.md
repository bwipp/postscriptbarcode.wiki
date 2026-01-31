## Text Positioning

### textxalign

The **textxalign** option is used to specify where to horizontally position the text.

#### Example: textxalign=offleft

```
Data:    Test
Options: includetext alttext=Test textxalign=offleft
Encoder: datamatrix
```

![](images/opttextxalign-offleft.svg)

#### Example: textxalign=left

```
Data:    Test
Options: includetext alttext=Test textxalign=left
Encoder: datamatrix
```

![](images/opttextxalign-left.svg)

#### Example: textxalign=center

```
Data:    Test
Options: includetext alttext=Test textxalign=center
Encoder: datamatrix
```

![](images/opttextxalign-center.svg)

#### Example: textxalign=right

```
Data:    Test
Options: includetext alttext=Test textxalign=right
Encoder: datamatrix
```

![](images/opttextxalign-right.svg)

#### Example: textxalign=offright

```
Data:    Test
Options: includetext alttext=Test textxalign=offright
Encoder: datamatrix
```

![](images/opttextxalign-offright.svg)

#### Example: textxalign=justify

```
Data:    Test
Options: includetext alttext=Test textxalign=justify
Encoder: datamatrix
```

![](images/opttextxalign-justify.svg)

### textyalign

The **textyalign** option is used to specify where to vertically position the text.

#### Example: textyalign=below

```
Data:    Test
Options: includetext alttext=Test textyalign=below
Encoder: qrcode
```

![](images/opttextyalign-below.svg)

#### Example: textyalign=bottom

```
Data:    Test
Options: includetext alttext=Test textyalign=bottom
Encoder: qrcode
```

![](images/opttextyalign-bottom.svg)

#### Example: textyalign=center

```
Data:    Test
Options: includetext alttext=Test textyalign=center
Encoder: qrcode
```

![](images/opttextyalign-center.svg)

#### Example: textyalign=top

```
Data:    Test
Options: includetext alttext=Test textyalign=top
Encoder: qrcode
```

![](images/opttextyalign-top.svg)

#### Example: textyalign=above

```
Data:    Test
Options: includetext alttext=Test textyalign=above
Encoder: qrcode
```

![](images/opttextyalign-above.svg)

### textdirection

The **textdirection** option is used to specify in which direction to orient text.

* `textdirection=forward`
* `textdirection=backward`
* `textdirection=upward`
* `textdirection=downward`

#### Example

```
Data:    Test
Options: includetext alttext=Test textxalign=offright textdirection=upward
Encoder: datamatrix
```

![](images/opttextdirection.svg)

### textxoffset

The horizontal position of the text in points relative to the leftmost bar or modules.

#### Example

```
Data:    TEST
Options: includetext textxoffset=-40
Encoder: code39
```

![](images/opttextxoffset.svg)

### textyoffset

The vertical position of the text in points relative to the base of the bars or modules.

#### Example

```
Data:    TEST
Options: includetext textyoffset=-20
Encoder: code39
```

![](images/opttextyoffset.svg)

#### Notes

* By default (in the absence of **textxalign** or **textyalign**), each character of text is placed immediately below the corresponding modules where this is possible.
* Where there isn't such a direct relationship then the default is to position the text centrally beneath the symbol.

### extratextxalign, extratextyalign, extratextdirection, extratextxoffset, extratextyoffset

Any extra text can be positioned using the `extratextxalign`, `extratextyalign`, `extratextdirection`, `extratextxoffset` and `extratextyoffset` options that function the same as their `textxalign`, `textyalign`, `textdirection`, `textxoffset` and `textyoffset` analogues.
