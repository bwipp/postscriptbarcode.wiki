## Symbol Dimensions

By default, symbols are rendered in normalised units: 1 point per narrow bar
for linear barcodes and 2 points per module for most 2D symbologies. Bar
heights default to 1 inch. These values produce pixel-locked output when
rendered at 72 DPI, ensuring crisp bitmaps without anti-aliasing artefacts.
For other resolutions, [**gridfit**](#gridfit) can snap modules to device pixel
boundaries. For output that conforms to application specifications such as the
GS1 Symbol Specification Tables, use [**physspec**](#physspec) mode.

### height

Height of longest bar, in inches.

#### Example

A 1/2 inch tall EAN-13:

```
Data:    9520123456788
Options: includetext height=0.5
Encoder: ean13
```

![](images/optheight.svg)

### width

Stretch the symbol to precisely this width, in inches.

#### Notes

* This parameter literally stretches the symbol and text to the desired width which may distort the human readable text.
* For information about resizing symbols read the article on [resizing symbols](Resizing-Symbols).

#### Example

A 2 inch wide Code 93 symbol:

```
Data:    TERRY
Options: width=2
Encoder: code93
```

![](images/optwidth.svg)


### physspec

Enable physical specification mode. The symbol is rendered at the correct
physical dimensions for the symbology, based on the nominal X-dimension and
height from the symbology's specification or selected Application Specification
Table (AST).

#### Notes

* When enabled, the output is dimensioned in millimetres according to the
  symbology's specification.
* Use **mag** to scale the symbol by a magnification factor relative to nominal.
* Use **xdim** or **hdim** to directly specify physical dimensions in mm,
  overriding the nominal values.
* Inkspread is adjusted to maintain a fixed physical reduction regardless of
  magnification.
* Not compatible with **width**.
* The output is resolution-independent (EPS/PDF compatible) unless
  [**gridfit**](#gridfit) is also enabled.

#### Example

An EAN-13 at 100% specification dimensions:

```
Data:    9520123456788
Options: includetext physspec
Encoder: ean13
```

An EAN-13 at 150% magnification:

```
Data:    9520123456788
Options: includetext physspec mag=1.5
Encoder: ean13
```

### propspec

Enable proportional specification mode. Adjusts bar heights to match the
specification's height-to-width ratio without changing the physical scale.

#### Notes

* Useful for bitmap output at the normalised scale where correct
  height-to-width proportions are desired without physical scaling.
* Requires the symbology to have both **xnom** and **hnom** defined (via AST or
  user override).
* Linear barcodes only.

#### Example

```
Data:    9520123456788
Options: includetext propspec
Encoder: ean13
```

### mag

Magnification factor for physical specification mode. Scales the symbol
relative to its nominal specification dimensions. Default: `1.0` (100%).

#### Notes

* Only meaningful with **physspec**.
* Mutually exclusive with **xdim** and **hdim**.

#### Example

A QR Code at twice the nominal X-dimension:

```
Data:    Hello
Options: physspec mag=2.0 xnom=0.330
Encoder: qrcode
```

### xdim

Directly specify the X-dimension (narrow bar width or module size) in
millimetres. Overrides the nominal value from the AST.

#### Notes

* Only meaningful with **physspec**.
* Mutually exclusive with **mag**.
* If neither **xdim** nor **xnom** is available, an error is raised.

#### Example

```
Data:    9520123456788
Options: includetext physspec xdim=0.400
Encoder: ean13
```

### hdim

Directly specify the bar height in millimetres. Overrides the nominal height
from the AST. Linear barcodes only.

#### Notes

* Only meaningful with **physspec**.
* Mutually exclusive with **mag**.

### xnom

Override the nominal X-dimension in millimetres. Normally provided by the
Application Specification Table (AST), but can be set by the user.

### hnom

Override the nominal bar height in millimetres. Normally provided by the AST.
Linear barcodes only.

### xmin

Override the minimum allowed X-dimension in millimetres. Normally provided by
the AST.

### xmax

Override the maximum allowed X-dimension in millimetres. Normally provided by
the AST.

### ast

Select an Application Specification Table profile. The default profile
(`default`) provides the symbology's own specification values. Named profiles
(e.g., `gs1.sst1` through `gs1.sst13`) provide GS1-application-specific
values.

#### Notes

* GS1 Symbol Specification Tables (SSTs) define X-dimension bounds and
  nominal heights for specific application contexts such as retail POS,
  general distribution, healthcare, and logistics.
* See the GS1 General Specifications, Section 5.12.3 for the full list of
  SSTs.

#### Example

An EAN-13 at GS1 SST 2 (general distribution) specification:

```
Data:    9520123456788
Options: includetext physspec ast=gs1.sst2
Encoder: ean13
```

### gridfit

When enabled, the renderer snaps symbol elements to device pixel boundaries,
producing crisp output at the target resolution.

This is most useful for non-vector formats rendered at low resolutions where
bar or module stability may adversely affect validity or scanning performance.

#### Notes

* Gridfit is automatically disabled for:
  * Symbologies with fractional bar widths (e.g. postal codes, Pharmacode).
  * Linear barcodes with a non-integer **barratio**.
* The device resolution is probed automatically. If the user provides
  **griddpi** then this value is used directly without hardware probing,
  which also enables gridfit to operate on devices that would otherwise be
  skipped (e.g. nullpage).
* When combined with [**physspec**](#physspec):
  * The effective X-dimension after snapping is validated against
    [**xmin**](#xmin) and [**xmax**](#xmax) bounds.
  * If rounding to the nearest whole pixel produces an X-dimension outside
    the specification bounds, the alternate rounding direction (ceiling or
    floor) is tried automatically.
  * If neither direction produces an in-spec result, an error is raised.

#### Example

```
Data:    9520123456788
Options: includetext gridfit
Encoder: ean13
```

### griddpi

Specify the target resolution for pixel-aligned rendering, in dots per inch.
This can be useful if the target device's resolution cannot be probed.

Setting **griddpi** automatically enables [gridfit](#gridfit).

#### Example

```
Data:    TESTING
Options: griddpi=300
Encoder: qrcode
```

