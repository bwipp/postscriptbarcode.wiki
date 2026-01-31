## Text Positioning

### textxalign

The **textxalign** option is used to specify where to horizontally position the text.

#### Example: textxalign=offleft

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offleft
Encoder: azteccode
```

![](images/opttextxalign-offleft.svg)

#### Example: textxalign=left

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=left
Encoder: azteccode
```

![](images/opttextxalign-left.svg)

#### Example: textxalign=center

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=center
Encoder: azteccode
```

![](images/opttextxalign-center.svg)

#### Example: textxalign=right

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=right
Encoder: azteccode
```

![](images/opttextxalign-right.svg)

#### Example: textxalign=offright

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright
Encoder: azteccode
```

![](images/opttextxalign-offright.svg)

#### Example: textxalign=justify

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=justify
Encoder: azteccode
```

![](images/opttextxalign-justify.svg)

### textyalign

The **textyalign** option is used to specify where to vertically position the text.

#### Example: textyalign=below

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textyalign=below
Encoder: azteccode
```

![](images/opttextyalign-below.svg)

#### Example: textyalign=bottom

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textyalign=bottom
Encoder: azteccode
```

![](images/opttextyalign-bottom.svg)

#### Example: textyalign=center

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textyalign=center
Encoder: azteccode
```

![](images/opttextyalign-center.svg)

#### Example: textyalign=top

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textyalign=top
Encoder: azteccode
```

![](images/opttextyalign-top.svg)

#### Example: textyalign=above

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textyalign=above
Encoder: azteccode
```

![](images/opttextyalign-above.svg)

### textdirection

The **textdirection** option is used to specify in which direction to orient text.

#### Example: textdirection=forward

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textdirection=forward
Encoder: azteccode
```

![](images/opttextdirection-forward.svg)

#### Example: textdirection=backward

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textdirection=backward
Encoder: azteccode
```

![](images/opttextdirection-backward.svg)

#### Example: textdirection=upward

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textdirection=upward
Encoder: azteccode
```

![](images/opttextdirection-upward.svg)

#### Example: textdirection=downward

```
Data:    Test
Options: includetext alttext=Test layers=8 textxalign=offright textdirection=downward
Encoder: azteccode
```

![](images/opttextdirection-downward.svg)

### textxoffset

The horizontal position of the text in points relative to the leftmost bar or modules.

#### Example

```
Data:    TEST
Options: includetext textxalign=center textxoffset=-40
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
