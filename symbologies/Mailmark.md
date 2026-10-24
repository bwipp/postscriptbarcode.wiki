### Mailmark

**Royal Mail Mailmark** is an implementation of the [Data Matrix](Data-Matrix) (ECC 200) barcode symbology for application within the Royal Mail postal system.

Uses:

* UK mail sorted and tracked by Royal Mail.

Variants:

* [Royal Mail Mailmark 4-state](Mailmark-4-state) is the 4-state barcode form of Mailmark, for mailers that cannot print Data Matrix.

Standards: Royal Mail Mailmark Barcode Definition Document.

#### Data and Options

* The data field input consists of 45 characters of Mailmark structured data (including required space padding) followed by variable-length, free-formatted customer data.
* The structured data consists of upper case letters, digits and spaces, whose interpretation by readers is in accordance with ISO/IEC 646 IRV (US-ASCII). The Royal Mail specification does not state the character set of the customer data.
* Note: Due to the fixed-length field format of the message data it is important to carefully preserve spaces in the data field.
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
* The mandatory **type** option is used to specify the size of the symbol, either `7` (24x24), `9` (32x32) or `29` (16x48).

#### Examples

A type 29 (16x48) symbol:

```
Data:    JGB 012100123412345678AB19XY1A 0             www.xyz.com
Options: type=29
Encoder: mailmark
```

![](images/mailmark-1.svg)
