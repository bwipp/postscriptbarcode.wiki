### Datastrip 2D

The **Datastrip 2D** symbology is a 2D barcode symbology in the form of a strip of rows of a fixed width, read by a swipe reader, that carries a field of text or binary data in compressed form with Reed-Solomon error correction.

Standards: ANSI/AIM BC15 - Datastrip 2D.

#### Data and Options

* The data field is the content of a single field of the symbol, which is text unless the **fieldtype** option says otherwise. It is compressed in the zlib format before being encoded.
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
* The **fieldtype** option gives the type of the field: `text` (the default), `jpeg`, `binary` or `jpeg2000`, or a number from 0 to 255 for a reserved or proprietary type, e.g. `fieldtype=16#21`.
* The **fieldsubtype** option gives the subtype of the field, from 0 to 255. The default is 0. For a text field 0 denotes US-ASCII, 2 UTF-16LE and 3 UTF-16BE.
* The **disposition** option gives the disposition byte of the field, from 0 to 255. The default is 0. Bit 0 asks the reader not to display the field and bit 1 asks it not to transmit the field; the other bits select special processing of the field.
* The **stripid** option identifies the system that created the symbol, as 12 hexadecimal digits. The default is all zeros.
* The **columns** option is used to specify the width of the data area in bytes, from 4 to 19. The default is 10. The symbol is eight modules per column plus twelve modules of framing wide, within a quiet zone of two modules at each side.
* The **rows** option is used to specify the number of data rows, from 31 to 3968. The symbol has four further rows of framing at each end. If unspecified the encoder will select the fewest rows that hold the data with at least a quarter of each block of bytes as error correction, which tolerates the substitution of an eighth of the block, the minimum that the specification requires.

#### Examples

A strip with the default width:

```
Data:    This is Datastrip 2D
Options:
Encoder: datastrip
```

![](images/datastrip-1.svg)

A narrow strip:

```
Data:    Marley was dead: to begin with. There is no doubt whatever about that. The register of his burial was signed by the clergyman, the clerk, the undertaker, and the chief mourner.
Options: columns=5
Encoder: datastrip
```

![](images/datastrip-2.svg)

A field of binary data:

```
Data:    ^000^001^002^253^254^255
Options: parse fieldtype=binary
Encoder: datastrip
```

![](images/datastrip-3.svg)
