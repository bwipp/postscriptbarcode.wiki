### Code 93 Extended

The **Code 93 Extended** barcode symbology is continuous, variable length and self-checking. It is based on [Code 93](Code-93) but can encode full 128 character ASCII using four additional shift characters: _($)_ _(%)_ _(/)_ _(+)_

Also known as: Code 93 Full ASCII.

Misnomers: Code 93i.

Variants:

* [Code 93](Code-93) is a simpler variant of the Code 93 Extended barcode symbology.

Standards: ANSI/AIM BC5 - USS Code 93 (full ASCII).

#### Data and Options

* The data field can consist of any ASCII data. The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters, e.g. `^029` for _GS_, etc.
* The **includecheck** option calculates the two check digits.
* The **validatecheck** option is not available, since the check characters need not be ASCII characters.

#### Examples

A symbol encoding lowercase and special characters:

```
Data:    Code93Ext!
Options: includecheck
Encoder: code93ext
```

![](images/code93ext-1.svg)

A symbol using the parse option to encode a _GS_ control character:

```
Data:    Code93^029Extended
Options: parse includecheck
Encoder: code93ext
```

![](images/code93ext-2.svg)
