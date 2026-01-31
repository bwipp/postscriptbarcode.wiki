## Symbol Colors

Colors can be specified as a hex `RRGGBB` value (RGB) or a hex `CCMMYYKK` value (CMYK) or a predefined color name beginning with "`_`".

For information about advanced use of colors (separations, non-standard colour spaces, etc.) read the article on [named colors](Named-Colors).

### barcolor

Color of the bars or dark modules.

#### Example

```
Data:    Color
Options: barcolor=AA0000
Encoder: datamatrix
```

![](images/optbarcolor.svg)

### backgroundcolor

Color of the light background or light modules.

#### Example

```
Data:    Color
Options: backgroundcolor=FFFFCC
Encoder: datamatrix
```

![](images/optbackgroundcolor.svg)

### bordercolor

Color of the border.

#### Example

```
Data:    Color
Options: showborder borderwidth=3 bordercolor=0000AA
Encoder: datamatrix
```

![](images/optbordercolor.svg)

### textcolor

Color of the text.

#### Example

```
Data:    Color
Options: includetext alttext=Color textcolor=008800
Encoder: datamatrix
```

![](images/opttextcolor.svg)

### extratextcolor

Color of any extra text.

#### Example

```
Data:    Color
Options: extratext=LABEL extratextcolor=AA00AA
Encoder: datamatrix
```

![](images/optextratextcolor.svg)

### Combined Example

Multiple color options used together:

```
Data:    Color
Options: includetext alttext=Color showborder borderwidth=2 barcolor=AA0000 backgroundcolor=FFFFCC bordercolor=0000AA textcolor=008800
Encoder: datamatrix
```

![](images/optcolorcombined.svg)
