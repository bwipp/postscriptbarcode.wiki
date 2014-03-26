#summary Reference for GS1 DataBar Expanded Stacked

=GS1 DataBar Expanded Stacked=

GS1 DataBar Expanded Stacked is a variable-length, stacked-linear barcode symbology that can be used to encode a number of application identifiers.

Also known as: RSS Expanded Stacked.

Variants:

  * [Gs1Composite GS1 DataBar Expanded Stacked Composite] is a variant of GS1 DataBar Expanded Stacked that should be used when a CC-A or CC-B [Gs1Composite GS1 composite] 2D component is required.

Standards: ISO/IEC 24724, ITS Reduced Space Symbology (RSS), GS1 General Specifications.

===Data and Options===

  * The data field input is provided in [Gs1AiFormat GS1 Application Identifier standard format].
  * For maximal efficiency, if the data contains a number of application identifiers matching any of the specifications below then they should be provided in this given order:
    * `(01)9...(3103)...`
    * `(01)9...(3202)...`
    * `(01)9...(3203)...`
    * `(01)9...(310x/320x)...(11/13/15/17)...`
    * `(01)9...(310x/320x)...`
    * `(01)9...(392x)...`
    * `(01)9...(393x)...`
    * `(01)...`
  * The *segments* options is used to specify the maximum number of segments per row. It must be an even number. The default is 4.
  * The *linkage* option signifies the presence of a [Gs1Composite GS1 composite] 2D component.

===Examples===

{{{
0 0 moveto ((01)95012345678903(3103)000123) (segments=4) /databarexpandedstacked /uk.co.terryburton.bwipp findresource exec
}}}

http://wiki.postscriptbarcode.googlecode.com/git/images/databarexpandedstacked-1.png
