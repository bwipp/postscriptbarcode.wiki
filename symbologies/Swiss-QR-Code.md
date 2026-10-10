### Swiss QR Code

**Swiss QR Code** is a variant of the [QR Code](QR-Code) barcode symbology for use with the QR-bill application supporting Swiss payments.

Uses:

* Swiss and Liechtenstein payment slips (QR-bill).

Standards: Swiss Implementation Guidelines QR-bill, ISO/IEC 18004, ITS - QR Code.

#### Data and Options

* The data field input is provided in the format described in the Swiss Implementation Guidelines QR-bill document.
* The **version** option is used to specify the size of the symbol, 5 to 25. This is not typically specified.
* If the **version** is unspecified the encoder will default to creating a symbol that is the minimum size to represent the given data at the selected error correction level.
* _Deprecated_: The **suppresskanjimode** option will prevent the use of Kanji Mode internal encodation. Some readers erroneously consider a Kanji Mode section as an indication that the affected part of the message should be interpreted using a Shift-JIS character set rather than as a data compaction strategy.

Note: Swiss QR Code specifies that the image shall be 46mm x 46mm (excluding
quiet zone), irrespective of QR Code version, and is overlaid with a fixed 7mm
x 7mm Swiss Cross pattern. The Swiss Cross pitch bears no relation to the
module width of the QR symbol, so we must assume that the application provides
sufficient resolution throughout the print process that defects produced by
issues such as pixel grazing are insignificant. Therefore, unlike most other
encoders, we do not pick a fixed module width to assist with grid fitting but
rather ensure that the image is scaled to a fixed size, per the specification.

#### Examples

A QR-bill payment with structured creditor reference:

```
Data:    SPC^010\
         0200^010\
         1^010\
         CH5800791123000889012^010\
         S^010\
         Robert Schneider AG^010\
         Rue du Lac^010\
         1268^010\
         2501^010\
         Biel^010\
         CH^010\
         ^010\
         ^010\
         ^010\
         ^010\
         ^010\
         ^010\
         ^010\
         199.95^010\
         CHF^010\
         S^010\
         Pia-Maria Rutschmann-Schnyder^010\
         Grosse Marktgasse^010\
         28^010\
         9400^010\
         Rorschach^010\
         CH^010\
         SCOR^010\
         RF18539007547034^010\
         ^010\
         EPD
Options: parse
Encoder: swissqrcode
```

![](images/swissqrcode-1.svg)
