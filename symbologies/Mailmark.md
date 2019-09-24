### Royal Mail Mailmark

**Royal Mail Mailmark** is an implementation of the [Data Matrix](Data-Matrix) (ECC 200) barcode symbology for application without the Royal Mail postage system.

Standards: Royal Mail Mailmark Barcode Definition Document

#### Data and Options

  * The data field input consists of 45 characters of Mailmark structured data (including required space padding) followed by variable-length, free-formatted customer data.
  * The mandatory **type** option is used to specify the size of the symbol, either `7`, `9` or `29`.

#### Example

```
Data:    JGB 012100123412345678AB19XY1A 0             www.xyz.com
Options: type=29
Encoder: mailmark
```

