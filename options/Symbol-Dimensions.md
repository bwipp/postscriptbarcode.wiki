## Symbol Dimensions

By default, symbols are rendered in normalised units: 1 point per narrow bar
for linear barcodes and 2 points per module for most 2D symbologies. Bar
heights default to 1 inch for linear symbologies. These values produce pixel-locked output when
rendered at 72 DPI, ensuring crisp bitmaps without anti-aliasing artefacts.

Three specification-aware modes adjust symbol dimensions to match symbology
or application standards:

* [**loosespec**](#loosespec) scales the symbol to its correct physical dimensions
  when specification data is available, silently falling back to default
  dimensions when it is not. Combine with [**gridfit**](#gridfit) for bitmap
  output. The recommended mode for most use cases.

* [**strictspec**](#strictspec) is the strict variant of loosespec — it requires
  specification data to be available and validates that the effective
  X-dimension is within specification bounds, raising an error otherwise.
  For production validation.

* [**propspec**](#propspec) keeps the 1-point-per-module coordinate system but
  adjusts bar heights to the specification's height-to-width ratio,
  pixel-locked to whole points. For EPS output where device-dependent
  operators are not available.

All three modes derive their values from Application Specification Tables
([**ast**](#ast)) which encode the symbology's specification parameters (nominal
X-dimension, height, and bounds). User-supplied values override the AST.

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


### loosespec

Enable best-fit specification mode. The symbol is rendered at its correct
physical dimensions when specification data is available. When the
specification data is incomplete (e.g. no nominal X-dimension) or the
effective X-dimension falls outside specification bounds, the symbol is
rendered without error using the best available dimensions.

#### Notes

* When the AST does not provide **xnom** and the user has not set **xdim**,
  strictspec is silently disabled and the symbol renders at default
  (1-point-per-module) dimensions.
* When the effective X-dimension falls outside **xmin**/**xmax** bounds, the
  bounds check is skipped and the symbol renders at the resolved
  dimensions.
* Not compatible with **height** or **width** — if either is provided, loosespec
  and strictspec are silently disabled.
* Combine with [**gridfit**](#gridfit) for bitmap output to align module
  boundaries to the device pixel grid.
* Can be set globally via global context to apply to all symbols:
  ```postscript
  /uk.co.terryburton.bwipp.global_ctx << /loosespec true >> def
  ```

#### Example

An EAN-13 at best-fit specification dimensions:

```
Data:    9520123456788
Options: includetext loosespec
Encoder: ean13
```

![](images/optloosespec.svg)

All symbols at specification dimensions, bitmap at 300 DPI:

```postscript
/uk.co.terryburton.bwipp.global_ctx << /loosespec true >> def
10 10 moveto (9520123456788) (includetext gridfit griddpi=300)
/ean13 /uk.co.terryburton.bwipp findresource exec
```


### strictspec

Enable strict physical specification mode. The renderer scales the symbol to
its correct physical dimensions in millimetres, based on the nominal
X-dimension and height from the symbology's specification or selected
Application Specification Table ([**ast**](#ast)).

#### Notes

* Unlike [**loosespec**](#loosespec), strictspec is strict: it raises an error
  if **xnom** or **xdim** is not available, or if the effective X-dimension
  falls outside specification bounds. Use strictspec for production
  validation; use loosespec for general-purpose output.
* Use **mag** to scale the symbol by a magnification factor relative to nominal.
* Use **xdim** or **hdim** to directly specify physical dimensions in mm,
  overriding the nominal values.
* Inkspread is adjusted to maintain a fixed physical reduction regardless of
  magnification.
* Not compatible with **height** or **width**.
* EPS-safe without [**gridfit**](#gridfit). When gridfit is also enabled
  without an explicit **griddpi**, device-dependent operators are used to
  probe the resolution (not EPS-safe).

#### Example

An EAN-13 at 100% specification dimensions:

```
Data:    9520123456788
Options: includetext strictspec
Encoder: ean13
```

![](images/optstrictspec.svg)

An EAN-13 at 150% magnification:

```
Data:    9520123456788
Options: includetext strictspec mag=1.5
Encoder: ean13
```

![](images/optstrictspecmag.svg)

### propspec

Enable proportional specification mode. The symbol stays at 1 point per
module but bar heights are adjusted to match the specification's
height-to-width ratio. The derived height is rounded to a whole number
of points so that bars remain pixel-locked at 72 DPI.

This bakes the specification's height-to-width ratio into the symbol so
that any rasteriser at any DPI produces output with the correct
proportions — without requiring the rasteriser to understand physical
barcode dimensions. The symbol stays at 1 point per module, so the
caller (or RIP, or print driver) simply renders the PostScript at the
target resolution and the proportions are correct.

For workflows where the caller controls the PostScript interpreter
directly, [**loosespec**](#loosespec) (optionally with [**gridfit**](#gridfit))
provides a more complete solution including physical X-dimension scaling.

#### Notes

* The coordinate system remains at 1 point per module — only bar height
  changes.
* When the user also supplies an explicit **height**, it acts as a
  multiplier on the specification-derived height (e.g. `height=1.5` for
  150% of spec height; `height=1.0` is identity). This allows fine-tuning
  of the proportional height without needing to know the absolute value.
* If the AST does not provide **hnom** (or the encoder has no AST),
  `propspec` is a harmless no-op — bar height falls back to the encoder's
  default.
* EPS-safe: no device-dependent operators are used.
* Linear barcodes only.

#### Example

An EAN-13 with specification-proportional bar height:

```
Data:    9520123456788
Options: includetext propspec
Encoder: ean13
```

![](images/optpropspec.svg)


### mag

Magnification factor for physical specification mode. Scales the symbol
relative to its nominal specification dimensions. Default: `1.0` (100%).

#### Notes

* Only meaningful with **strictspec**.
* Mutually exclusive with **xdim** and **hdim**.
* For a linear symbol the bar height is scaled with the X-dimension: the nominal height (**hnom**) is multiplied by **mag** too, so the symbol keeps its proportions.

#### Example

A QR Code at twice the nominal X-dimension:

```
Data:    Hello
Options: strictspec mag=2.0 xnom=0.330
Encoder: qrcode
```

![](images/optmag.svg)

### xdim

Directly specify the X-dimension (narrow bar width or module size) in
millimetres. Overrides the nominal value from the AST.

#### Notes

* Only meaningful with **strictspec**.
* Mutually exclusive with **mag**.
* If neither **xdim** nor **xnom** is available, an error is raised.
* The bar height is not scaled with it: **xdim** and **hdim** are explicit physical overrides, so a linear symbol keeps its nominal bar height whatever the X-dimension. To scale both together use **mag** instead; to set the height as well, add **hdim**.

#### Example

```
Data:    9520123456788
Options: includetext strictspec xdim=0.400
Encoder: ean13
```

![](images/optxdim.svg)

### hdim

Directly specify the bar height in millimetres. Overrides the nominal height
from the AST. Linear barcodes only.

#### Notes

* Only meaningful with **strictspec**.
* Mutually exclusive with **mag**.
* A height below the specification's nominal height truncates the bars. The GS1 General Specifications allow a truncated symbol only where a full-height one cannot possibly be printed, because truncation removes omnidirectional scanning, and never truncate a symbol printed at its minimum size. To make a smaller symbol, use **mag**.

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
Options: includetext strictspec ast=gs1.sst2
Encoder: ean13
```

![](images/optast.svg)

### gridfit

When enabled, the renderer adjusts the symbol scale so that module boundaries align
to the device pixel grid, eliminating anti-aliasing artefacts.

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
* When combined with [**strictspec**](#strictspec):
  * The effective X-dimension after snapping is validated against
    [**xmin**](#xmin) and [**xmax**](#xmax) bounds.
  * If rounding to the nearest whole pixel produces an X-dimension outside
    the specification bounds, the alternate rounding direction (ceiling or
    floor) is tried automatically.
  * If neither direction produces an in-spec result, an error is raised.
* When combined with [**loosespec**](#loosespec): if neither rounding direction
  produces an in-spec result, the snap closest to the nominal X-dimension
  is chosen instead of raising an error.
* MaxiCode follows the practical printing guidance of ISO/IEC 16023 Annex J:
  the module pitch, row pitch and module height are each a whole number of
  device pixels, chosen so that the symbol size remains within specification,
  and below 30 pixels per module (about 850 DPI) the hexagons and the finder
  pattern rings are drawn as pixel fonts so that every module is rendered
  identically, whatever the interpreter.
* With [**dotty**](Element-Properties#dotty), each dot is a disc of whole
  device pixels, and below 30 pixels per module the dots are drawn as pixel
  fonts so that every dot is rendered identically, whatever the interpreter.

#### Example

```
Data:    9520123456788
Options: includetext gridfit
Encoder: ean13
```

![](images/optgridfit.svg)

### griddpi

Specify the target resolution for grid-aligned module boundaries, in dots per inch.
This can be useful if the target device's resolution cannot be probed.

Setting **griddpi** automatically enables [gridfit](#gridfit).

#### Example

```
Data:    TESTING
Options: griddpi=300
Encoder: qrcode
```

![](images/optgriddpi.svg)

