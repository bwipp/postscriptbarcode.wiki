## Element Properties

These are options that allow you to compensate for print gain or print loss resulting from the properties of the printing process or substrate. 

### inkspread

For linear barcodes, the amount by which to reduce the bar widths to compensate for inkspread, in points.

For matrix barcodes, the amount by which the reduce the width and height of dark modules to compensate for inkspread, in points.

For MaxiCode, the amount by which the reduce the width and height of hexagons to compensate for inkspread, in points.

#### Notes

* Negative values will increase the bar width.

#### Example

Code 39 for a printer with very runny ink:

```
Data:    TEZ
Options: inkspread=0.6
Encoder: code39
```

![](images/optinkspread.png)


### inkspreadh

For matrix barcodes, the amount by which the reduce the width of dark modules to compensate for inkspread, in points.

Note: inkspreadh is most useful for stacked-linear type barcodes such as PDF417 and Codablock F.


### inkspreadv

For matrix barcodes, the amount by which the reduce the height of dark modules to compensate for inkspread, in points.


### dotty

For matrix barcodes, render the modules as dots rather than squares. The dot radius can be adjusted using the **inkspread** option.

#### Example

QR Code rendered with circular modules:

```
Data:    DOTTY
Options: dotty
Encoder: qrcode
```

![](images/optdotty.png)

#### Example

PDF417 with differential inkspread compensation:

```
Data:    Test
Options: columns=2 inkspreadh=0.5 inkspreadv=0.2
Encoder: pdf417
```

![](images/optinkspreadhv.png)
