### QR Code

The **QR Code** symbology is a 2D matrix-style barcode symbology that can encode full 256 character extended-ASCII.

Also known as: Quick Response Code.

Uses:

* Content for phones: web links, Wi-Fi network details, contact cards, email, phone numbers, text messages, locations and calendar events.
* SEPA credit transfers (EPC QR Code, also known as GiroCode).
* Mobile airline boarding passes (IATA Bar Coded Boarding Pass).
* Unit packets and aggregated packaging of tobacco products under EU traceability Regulation (EU) 2018/574, with error correction level H.
* Merchant payment QR codes to the EMVCo QR Code Specification, such as Brazil's Pix.
* Automotive transport labels (Global Transport Label: Odette, AIAG B-16, VDA 4994).

Variants:

* [Micro QR Code](Micro-QR-Code) is a small QR Code that is used in applications that require a small symbol space.
* [Rectangular Micro QR Code](Rectangular-Micro-QR-Code) is a rectangular variant that provides a compact symbol suitable for narrow, elongated spaces.
* [GS1 QR Code](GS1-QR-Code) is a variant that should be used when encoding data that is in [GS1 Application Identifier standard format](GS1-Application-Identifier-Standard-Format).
* [GS1 Digital Link QR Code](GS1-Digital-Link-QR-Code) is a variant that should be used when encoding a GS1 Digital Link URI.
* [HIBC QR Code](HIBC-Symbols) is a variant of QR Code that should be used when encoding HIBC formatted data.
* [Swiss QR Code](Swiss-QR-Code) is a variant of the QR Code for use with the QR-bill application supporting Swiss payments.

Standards: ISO/IEC 18004, JIS X 0510, ITS - QR Code, AIM ISS - QR Code.

#### Data and Options

* The data field can contain any extended ASCII data. The default interpretation of data by readers is in accordance with ISO/IEC 8859-1. When supported by the receiver characters from other code pages can be encoded using Extended Channel Interpretation (ECI).
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^FNC1`: FNC1. _Recommendation: Consider [GS1 QR Code](GS1-QR-Code) for encoding GS1 AI syntax data._
  * `^ECI000000` to `^ECI999999`: ECI indicators
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator of one letter or two digits at the start of the data, e.g. `^FNC@T...` or `^FNC@99...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position).
  * An FNC1 before any data, or FNC1 in second position, selects FNC1 mode, in which any further FNC1 is a field separator. Without FNC1 mode an FNC1 after data cannot be encoded.
  * ECIs are not available with FNC1 in first or second position.
* The **eclevel** option is used to specify the error correction level:
  * `eclevel=L` - Low
  * `eclevel=M` - Medium (default)
  * `eclevel=Q` - Quality
  * `eclevel=H` - High
  * A higher level lets the symbol be read with more of it damaged, such as by wear or by a logo printed over its centre, at the cost of a larger symbol. Some applications fix the level, such as M for an EPC QR Code or a Swiss QR-bill, and H for unit packets of tobacco under Regulation (EU) 2018/574.
* The **fixedeclevel** option will prevent the error correction level from being opportunistically raised when a better fit to the current matrix is possible.
* The **version** option is used to specify the size of the symbol, 1 to 40.
* If unspecified the encoder will select the version of the symbol that is the minimum size to represent the given data at the selected error correction level.
* The **mask** option is used to specify the mask pattern, 1 to 8. If unspecified the encoder selects the best mask.
* The **sampos**, **samtotal** and **samparity** options make the symbol one of a Structured Append sequence of 2 to 16 symbols, which a reader reassembles into a single message. All three are required:
  * **sampos** is the position of the symbol in the sequence, from 1 to **samtotal**.
  * **samtotal** is the number of symbols in the sequence.
  * **samparity** is the parity of the whole message, from 0 to 255, and is the same in every symbol of the sequence. It is the XOR of the bytes of the message, and is reported by the encoder for the data that it encodes (see [Developing a Frontend to BWIPP](Developing-a-Frontend-to-BWIPP)), so the parity of a message is the XOR of the parities reported for its parts.
  * Structured Append is not available for Micro QR Code, Rectangular Micro QR Code, GS1 QR Code, GS1 Digital Link QR Code or Swiss QR Code symbols.
* _Deprecated_: The **suppresskanjimode** option will prevent the use of Kanji Mode internal encodation. Some readers erroneously consider a Kanji Mode section as an indication that the affected part of the message should be interpreted using a Shift-JIS character set rather than as a data compaction strategy. There's nothing that can be done other than to disable the use of Kanji Mode data compaction for symbols intended to be read by such broken readers.
* _Deprecated_: The **format** option is used to specify the symbol type, either:
  * `full` (default)
  * `micro`: Consider [Micro QR Code](Micro-QR-Code) for Micro QR Code symbols.
  * `rmqr`: Consider [Rectangular Micro QR Code](Rectangular-Micro-QR-Code) for rMQR symbols.


#### Common Content

Phones recognise the following formats, which are conventions documented by [ZXing](https://github.com/zxing/zxing/wiki/Barcode-Contents) rather than part of the QR Code standard:

Content | Data
------- | ----
Web link | `https://example.com/`
Wi-Fi network | `WIFI:T:WPA;S:network;P:password;;` with `T` one of `WEP`, `WPA` (which also serves WPA2 personal networks), `WPA2-EAP` or `nopass`, and `H:true` added for a hidden network. In the network name and password, `\`, `;`, `,`, `"` and `:` are each preceded by `\`.
Email | `mailto:someone@example.com`
Phone number | `tel:+12125551212`
Text message | `sms:+18005551212:Message` (`SMSTO:` is also seen)
Location | `geo:40.71872,-73.98905,100` (latitude, longitude and optionally altitude)
Contact | `MECARD:N:Owen,Sean;TEL:12125551212;EMAIL:srowen@example.com;;`, or a vCard from `BEGIN:VCARD` to `END:VCARD`
Calendar event | An iCalendar event from `BEGIN:VEVENT` to `END:VEVENT`

The European Payments Council's [EPC QR Code](https://www.europeanpaymentscouncil.eu/sites/default/files/kb/file/2024-03/EPC069-12%20v3.1%20Quick%20Response%20Code%20-%20Guidelines%20to%20Enable%20the%20Data%20Capture%20for%20the%20Initiation%20of%20an%20SCT.pdf), also known as GiroCode, initiates a SEPA credit transfer. Its data is a series of lines separated by line feeds: `BCD`, the version `002`, the character set (`1` for UTF-8), `SCT`, the beneficiary's BIC (optional within the EEA), name and IBAN, then optionally the amount (such as `EUR12.30`), a purpose code, and a structured reference or unstructured remittance text. It uses error correction level M (`eclevel=M`), within QR Code version 13 (331 bytes).

#### Examples

Identical symbols, the latter using the parse option:

```
Data:    QR Code
Options:
Encoder: qrcode
```

```
Data:    QR ^067ode
Options: parse
Encoder: qrcode
```

![](images/qrcode-1.svg)

A fixed-size symbol with increased error correction:

```
Data:    QR CODE 1234
Options: version=10 eclevel=Q
Encoder: qrcode
```

![](images/qrcode-2.svg)

