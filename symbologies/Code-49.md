### Code 49

The **Code 49** barcode symbology is a 2D stacked-linear barcode that can encode 128 character ASCII.

Also known as: USS-49.

Standards: ANSI/AIM BC6 - USS Code 49.

#### Data and Options

* The input can consist of any ASCII data. The interpretation of data by readers is in accordance with ISO/IEC 646 IRV (US-ASCII).
* When the **parse** option is specified, any instances of `^NNN` in the data field are replaced with their equivalent ASCII value, useful for specifying unprintable characters.
* When the **parsefnc** option is specified, non-data function characters can be specified by escape sequences:
  * `^FNC1`: FNC1
  * `^FNC2`: FNC2
  * `^FNC3`: FNC3
  * `^FNC@`: FNC1 in second position, written before an AIM application indicator at the start of the data, e.g. `^FNC@T...`. See [FNC1 in second position](Input-Processing#fnc1-in-second-position). Code 49 can encode an upper case letter, or a lower case letter except with **append**, but not two digits. It is not available with Structured Append.
* The **sam** option specifies this symbol is part of multi-part structured data held in up to nine "mode 3" symbols. For example `sam=25` specifies this to be the second symbol in a group of five symbols.
* The **sampos** and **samtotal** options are an alternative to **sam** that give the position and the total separately, for example `sampos=2 samtotal=5`. They cannot be combined with **sam**.
* The **append** option specifies that this symbol is an alphanumeric continuation symbol ("mode 1").
* The **rows** option specifies the number of rows in the symbol, between _2_ and _8_.
* If **rows** is unspecified the encoder will default to the smallest number of rows that can hold the given data.
* The **rowheight** option specifies the height of the bars in each row in modules, from _8_ to _50_. The default is _8_.
* The **sepheight** option specifies the height of the separator bars enclosing the rows in modules, from _1_ to _5_. The default is _1_.

#### Examples

A basic symbol:

```
Data:    MULTIPLE ROWS IN CODE 49
Options:
Encoder: code49
```

![](images/code49-1.svg)

A symbol with a fixed number of rows:

```
Data:    CODE 49
Options: rows=8
Encoder: code49
```

![](images/code49-2.svg)

A symbol with custom row and separator heights:

```
Data:    Tall bars, fat separators
Options: rows=8 rowheight=12 sepheight=2
Encoder: code49
```

![](images/code49-3.svg)
