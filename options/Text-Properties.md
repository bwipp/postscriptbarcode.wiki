#summary Reference for options affecting the properties of text

=Text Properties=

==includetext==

Show human readable text for data in symbol.

*Notes*

  * If a character in the data does not have a printable representation then it is not displayed

*Example*

Display the text encoded in this Code 39 symbol:

{{{
0 0 moveto (SEE ME) (includetext) /code39 /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/optincludetext.png

==textfont==

The font name for text.

*Notes*

  * The font name must be the literal name of a PostScript font that is available to the system.
  * This option should be used in combination with the *includetext* option.

*Example*

Customise the human readable text of this PostNet symbol

{{{
0 0 moveto (64501) (includetext textfont=Times textsize=9) /postnet /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/opttextfont.png

==textsize==

The font size of the text in points.

*Note*

  * This option should be used in combination with the *includetext* option.

*Example*

Customise the human readable text of this PostNet symbol

{{{
0 0 moveto (64501) (includetext textfont=Times textsize=9) /postnet /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/opttextfont.png

==textgaps==

The inter-character spacing of the text.

*Note*

  * This option should be used in combination with the *textxalign* option.