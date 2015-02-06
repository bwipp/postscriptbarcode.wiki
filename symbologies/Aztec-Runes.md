Aztec Runes
-----------

**Aztec Runes** are a set of small barcode symbols that are used for special applications.

Variants:

[Aztec Code](Aztec-Code) is a 2D matrix-style barcode symbology that can encode full 256 character extended-ASCII.

Standards: ISO/IEC 24778, ANSI/AIM BC13 - ISS Aztec Code.

### Data and Options

  * The data field contains the rune number `0` to `255`.

### Examples

```
0 0 moveto (25) ()
/aztecrune /uk.co.terryburton.bwipp findresource exec
```

![](images/aztec-3.png)
