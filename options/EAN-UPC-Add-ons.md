## EAN-UPC Add Ons

### addontextfont

The font name of the add on text.

#### Notes

  * The font name must be the literal name of a PostScript available font.
  * These options must be used in combination with the **includetext** option.

### addontextsize

The size of the add on text, in points

#### Notes

  * These options must be used in combination with the **includetext** option.

#### Example

Customise the human readable text of this USPS POSTNET symbol

```
Data:    64501
Options: includetext textfont=Times-Roman textsize=9
Encoder: postnet
```

![](images/opttextfont.png)

### addontextxoffset

Overrides the default horizontal positioning of the add on text.

### addontextyoffset

Overrides the default vertical positioning of the add on text.

