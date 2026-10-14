### EMV QR Code

**EMV QR Code** is a variant of the [QR Code](QR-Code) barcode symbology that carries the merchant-presented payment data of the EMV QR Code Specification for Payment Systems, which is the basis of national payment QR codes such as Pix (Brazil), Bharat QR (India), PayNow (Singapore), PromptPay (Thailand), DuitNow (Malaysia), QRIS (Indonesia) and KE-QR (Kenya).

Uses:

* Payment QR codes presented by merchants at the point of sale, under national schemes such as Pix, Bharat QR, PayNow, PromptPay, DuitNow, QRIS and KE-QR.

Standards: EMV QR Code Specification for Payment Systems (EMV QRCPS) - Merchant-Presented Mode; ISO/IEC 18004.

#### Data and Options

* The data field is the payload of data objects, each a two-digit ID, a two-digit length and a value of that many characters, beginning with the Payload Format Indicator `000201` and ending with the CRC object `6304` and its four upper case hexadecimal digits.
* If the CRC object is omitted then the encoder will calculate and add it. If it is given then it is verified.
* The encoder validates the data objects of the specification:
  * Each ID appears at most once, and IDs 65 to 79 are reserved.
  * At least one Merchant Account Information object, IDs 02 to 51, is present, and the templates 26 to 51 and 80 to 99 begin with a Globally Unique Identifier.
  * The Merchant Category Code (52), Transaction Currency (53), Country Code (58), Merchant Name (59) and Merchant City (60) are present and well formed.
  * The Point of Initiation Method (01), Transaction Amount (54), Tip or Convenience Indicator with its fixed or percentage fee (55 to 57), Postal Code (61), Additional Data Field Template (62) and Merchant Information Language Template (64) are well formed when present.
* The alternate language template may contain UTF-8 text, whose lengths count characters.
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent byte value.
* The options of [QR Code](QR-Code), such as **eclevel**, are available, except for Structured Append.

#### Examples

A static merchant code, with the CRC calculated by the encoder:

```
Data:    00020101021126310015COM.EXAMPLE.PAY0108123456785204581253038405802US5913CORNER BAKERY6009SPRINGTON
Options:
Encoder: emvqrcode
```

![](images/emvqrcode-1.svg)
