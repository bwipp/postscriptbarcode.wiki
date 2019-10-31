### Data Matrix Rectangular

The **Data Matrix Rectangular** symbology is a rectangular variant of [Data Matrix](Data-Matrix).

Variants:

  * [Data Matrix](Data-Matrix) is the standard square variant of the symbology.
  * [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension) is a variant of Data Matrix Rectangular that provides a greater range of symbol dimensions.

Standards: ISO/IEC 16022, ANSI/AIM BC11 - ISS Data Matrix.


#### Data and Options

  * The data field can contain any extended ASCII data. The default interpretation of data by readers is in accordance with ISO/IEC 8859-1.
  * When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value. This is useful for specifying unprintable characters.
  * When the **parsefnc** option is specified, non-data function characters can be specified by `^FNC1`, `^PROG`.
  * _Deprecated: For internal use._ When the **parsefnc** option is specified, non-data function characters can be specified by `^MAC5`, `^MAC6`.
  * Whenever the data field contains suitable input, the encoder will compress ISO/IEC 15434 structured data (internally using the 05 Macro and 06 Macro codewords.)
  * When the **dotty** option is specified the modules are rendered as dots rather than squares. The dot radius can be adjusted using the **inkspread** option.
  * _Deprecated: Use [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension)._ The **dmre** option enables Data Matrix Rectangular Extension symbols based on the ISO/IEC standard, which increases the number of rectangular symbol sizes available.
  * _Deprecated: Use [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension) with the same option._ The **dindmre** option enables Data Matrix Rectangular Extension symbols based on the AIM + DIN standard, which increases the number of rectangular symbol sizes available.
  * The **columns** and **rows** options are used to specify the size of the symbol.
  * The **version** option can also be used to specify the symbol size, as `version=RxC`. Valid options are:
    * Default: _8x18_, _8x32_, _12x26_, _12x36_, _16x36_, _16x48_
    * With `dmre` (_Deprecated: Use [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension)_): _8x18_, _8x32_, _8x48_, _8x64_, _8x80_, _8x96_, _8x120_, _8x144_, _12x26_, _12x36_, _12x64_, _12x88_, _16x36_, _16x48_, _16x64_, _20x36_, _20x44_, _20x64_, _22x48_, _24x48_, _24x64_, _26x40_, _26x48_, _26x64_
    * With `dindmre` (_Deprecated: Use [Data Matrix Rectangular Extension](Data-Matrix-Rectangular-Extension) with dindmre option_): _8x18_, _8x32_, _8x48_, _8x64_, _12x26_, _12x36_, _12x64_, _16x36_, _16x48_, _16x64_, _24x32_, _24x36_, _24x48_, _24x64_, _26x32_, _26x40_, _26x48_, _26x64_
  * If **columns**, **rows** and **version** are unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data.
  * The **raw** option denotes that the data field is providing the input as pre-encoded codewords in `^NNN` format, suitable for direct low-level encoding.

#### Examples

A rectangular symbol with a fixed size:

```
Data:    Rectangular
Options: version=16x48
Encoder: datamatrixrectangular
```

![](images/datamatrix-3.png)
