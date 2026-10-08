### ISBN

An **ISBN** barcode is a variant of [EAN-13](EAN-13) that is used to identify books.

Also known as: ISBN-13, International Standard Book Number, Bookland EAN, Bookland EAN-13.

Variants:

* ISBN-10 is a legacy format that was deprecated for public use after 1st January 2007.

Standards: ISO 2108, ISO/IEC 15420, BS EN 797, GS1 General Specifications.

#### Data and Options

* The data should contain twelve or thirteen digits separated appropriately by dash characters _-_.
* The data can also be provided in legacy ISBN-10 format as nine or ten digits separated appropriately by dash characters _-_. This will be automatically upgraded to the ISBN-13 format.
* If the last digit of the primary data is not given then the ISBN check digit is calculated automatically, otherwise it will be verified.
* The primary data can optionally be followed by a space then two or five digits if an [EAN-2](EAN-2) or [EAN-5](EAN-5) add-on is required.
  * A five-digit add-on is typically used to represent the book's price, as a currency digit followed by four digits of price. The currency digits are set by each market's book industry, so check the local convention with the ISBN agency or trading partners:
    * In the US, the [Book Industry Study Group](https://www.bisg.org/barcoding-guidelines-for-the-us-book-industry) specifies a leading `5` for prices in US dollars, so `51299` represents US$12.99.
    * The same guidelines specify `90000` for a book with no cover price or whose price is not encoded.
    * In Canada, a leading `6` is reserved for prices in Canadian dollars.
  * A two-digit add-on is not typically used with ISBN.
* The **includetext** option should normally be supplied.
* The **guardwhitespace** option enables the display of whitespace guard marks.
* The following options control the placement and styling of the ISBN text above the symbol. Each is equivalent to the corresponding `extratext*` option:
  * **isbntext**: Override the ISBN label content
  * **isbntextfont**: PostScript font name for text above symbol
  * **isbntextsize**: Font size for the text above symbol, in points
  * **isbntextcolor**: Colour for the text above symbol
  * **isbntextxalign**, **isbntextyalign**: Alignment of the text above symbol
  * **isbntextxoffset**, **isbntextyoffset**: Position of the text above symbol, in points
  * **isbntextdirection**: Direction of the text above symbol
  * **isbntextgaps**: Gap between characters in the text above symbol, in points
  * **isbntextsubspace**, **isbntextsplit**, **isbntextlinegaps**: See [Text Properties](Text-Properties)
* _Deprecated._ The **legacy** option prevents ISBN-10 input from being upgraded to ISBN-13 and will result in a symbol that is obsolete and should not be used at point of sale.

#### Examples

##### ISBN-13

Identical symbols, input provided with and without an ISBN check digit:

```
Data:    978-1-873671-00-9
Options: includetext
Encoder: isbn
```

```
Data:    978-1-873671-00
Options: includetext
Encoder: isbn
```

![](images/isbn-1.svg)

An ISBN with a [five-digit add-on](EAN-5):

```
Data:    978-1-873671-00-9 54499
Options: includetext guardwhitespace
Encoder: isbn
```

![](images/isbn-2.svg)

The following ISBN-10 input will be automatically upgraded to a valid ISBN-13 symbol:

```
Data:    1-86074-271-8
Options: includetext
Encoder: isbn
```

```
Data:    1-86074-271
Options: includetext
Encoder: isbn
```

![](images/isbn-3.svg)

##### ISBN-10 (Legacy)

Note that ISBN-10 is a legacy format not for use at P.O.S.

The following will generate an obsolete ISBN-10 symbol:

```
Data:    1-86074-271-8
Options: legacy includetext guardwhitespace
Encoder: isbn
```

```
Data:    1-86074-271
Options: legacy includetext guardwhitespace
Encoder: isbn
```

![](images/isbn-4.svg)

##### Styling the ISBN label

The ISBN label can be styled using the `isbntext*` options (or the equivalent `extratext*`):

```
Data:    978-1-873671-00-9
Options: includetext isbntextcolor=FF0000 isbntextxalign=center
Encoder: isbn
```

![](images/isbn-5.svg)

