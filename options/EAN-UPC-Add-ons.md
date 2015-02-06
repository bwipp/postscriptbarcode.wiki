addontextfont
-------------

addontextsize
-------------

The font name and size of the add on text in points

### Notes

  * The font name must be the literal name of a PostScript available font.
  * These options must be used in combination with the **includetext** option.

### Example

Customise the human readable text of this USPS POSTNET symbol

```
0 0 moveto (64501) (includetext textfont=Times textsize=9)
/postnet /uk.co.terryburton.bwipp findresource exec
```

![](images/opttextfont.png)

addontextxoffset
----------------

addontextyoffset
----------------

Overrides the default positioning algorithm for the add on text.

