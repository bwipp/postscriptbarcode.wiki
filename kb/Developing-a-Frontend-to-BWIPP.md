Developing a Frontend to BWIPP
------------------------------

There are a number of frontends to BWIPP that vary in terms of the functionality that they expose and the way that they express this through their API or GUI, etc.

It would be nice to unify some of these projects but in the meantime this document attempts to provide some guidelines to apply when developing something that places BWIPP in the hands of developers and users.

The author would ideally like any language binding, library or graphical frontend to be representative of the complete functionality of the BWIPP resource and to be maintainable with minimal effort and these guideline help to achieve this goal.

The [Calling Convention](PostScript-Calling-Convention) describes the PostScript interface that frontends must target.


#### Make Early Contact with the BWIPP Author

Contact the author of BWIPP whilst you're still experimenting. I will try not to insist on my own way as it's you that will end up supporting your creation so I want you to be happy with it, but it will help everyone if there is some consistency between your code and the next person's.

**Author's commitment:** If I know about your project then I will make a best efforts commitment to assist with end user support and developer support for any library or application that makes a genuine attempt to adopt the principles given here.


#### Use the BWIPP C helper library and bindings...

Be aware that we have produced a C library and language-specific bindings with a common API to help with manipulating the BWIPP resources: https://github.com/bwipp/postscriptbarcode/tree/master/libs

You should attempt to use these where possible as it takes most of the pain out of working with the PostScript. If the API doesn't support something that you need then we can extend the interface as necessary.


#### ... or at least parse the BWIPP metadata 

If you choose to work directly with the PostScript then it is better to parse the inline metadata rather than embedding a load of static data in your code.

You should support new barcode formats automatically by scanning the barcode.ps metadata for `BEGIN/END ENCODER` blocks. From these extract descriptions, example data, options, etc. by using the `DESC`, `EXAM`, `EXOP`, ... stanzas within the `BEGIN/END ENCODER` blocks. See the [Metadata Specification](Metadata-Specification) for full details of the format.

Example BWIPP metadata for an encoder:

```
% --BEGIN ENCODER ean8--
% --REQUIRES preamble raiseerror renlinear ean5 ean2--
% --DESC: EAN-8
% --EXAM: 02345673
% --EXOP: includetext guardwhitespace
% --RNDR: renlinear
... PostScript resource definition here ...
% --END ENCODER ean8--
```

The best strategy is for libraries and graphical frontends to be light on compiled-in data and can therefore be enhanced by simply replacing the barcode.ps file.

To fully meet this objective may require extending the barcode.ps metadata to describe the individual options that are available for each encoder. The BWIPP author is certainly interested in having such a discussion so please make contact regarding your requirements.


#### Let Users Drive BWIPP Directly

Whether part of your design or as a fall back, allow advanced users to specify the data, options and encoder directly. This will allow them to access BWIPP functionality that you haven't anticipated or chosen to expose via your API or GUI.


#### Use BWIPP's Error Reporting

Use the BWIPP error reporting mechanism to provide specific error messages to users so that they can understand why a given input is invalid.

The preferred way to do this is to wrap the BWIPP invocation in a "stopped context" which allows you to handle BWIPP-specific exceptions. For example, the following will invoke BWIPP and on error will emit formatted, descriptive text of the error (e.g. `BWIPP ERROR: EAN-13 must be 12 or 13 digits`) to STDERR which the calling program can recognise as an error and prompt the user:

```
{  % "try" BWIPP invocation
  0 0 moveto (ABC) () /code39 /uk.co.terryburton.bwipp findresource exec
  showpage
} stopped {  % "catch" all exceptions
  $error /errorname get dup length string cvs 0 6 getinterval (bwipp.) ne {
    stop  % Rethrow non-BWIPP exceptions
  } if
  % Handle BWIPP exceptions, e.g. emit formatted error to stderr
  (%stderr) (w) file
  dup (\nBWIPP ERROR: ) writestring
  dup $error /errorname get dup length string cvs writestring
  dup ( ) writestring
  dup $error /errorinfo get dup length string cvs writestring
  dup (\n) writestring
  flushfile
  $error /newerror false put
  $error /errorinfo null put
} if
```

Less advised, but which may be useful in some circumstances, it is possible to override the PostScript VM's default handleerror procedure to recognise and take some special action when handling BWIPP-specific exceptions. For example, the following will invoke `barcode.ps` and on error will emit formatted, descriptive text of the error (e.g. `BWIPP ERROR: EAN-13 must be 12 or 13 digits`) to STDERR which the calling program can recognise as an error and prompt the user:

```
%!PS
errordict begin
/handleerror {
  $error begin
  errorname dup length string cvs 0 6 getinterval (bwipp.) eq {
    (%stderr) (w) file
    dup (\nBWIPP ERROR: ) writestring
    dup errorname dup length string cvs writestring
    dup ( ) writestring
    dup errorinfo dup length string cvs writestring
    dup (\n) writestring
    dup flushfile end quit
  } if
  end //handleerror exec
} bind def
end

% If necessary, set up anything else specific to the environment just here.

% Include the BWIPP resource, either directly or from PS
(barcode.ps) run

% Now make the calls to BWIPP
0 0 moveto (ABC) () /code39 /uk.co.terryburton.bwipp findresource exec
```

#### Locating the Resource

Allow the location of the `barcode.ps` file to be configured by the user so that non-admins users can provide a local version and distributions that deprecate bundled libraries can provide a separately packaged version.

In any case, use the following search order to locate the `barcode.ps` resource:

  1. `[%USER_SPECIFIED_LOCATION%]`
  2. `~/.[%APP_RC_DIRECTORY%]` (a user's own replacement)
  3. `[%APP_INSTALL_DIR%]` (a version you have bundled)
  4. `/usr/share/postscriptbarcode` (Fedora's postscriptbarcode package)
  5. `/usr/share/libpostscriptbarcode` (Debian's libpostscriptbarcode package)


#### Displaying the List of Supported Symbologies

To make the presentation of the list of barcode formats manageable any such list of barcodes should be rendered in the same/similar way as the [web-based generator](https://the-burtons.xyz/barcode-generator/).


#### Refer Users to the BWIPP Documentation

Point your users at the online BWIPP symbologies and options references.

The reference is written these in a way that is intended to be fairly environment agnostic but if you have any ideas or want to improve them in some way then please contribute.

* https://github.com/bwipp/postscriptbarcode/wiki/Symbologies-Reference
* https://github.com/bwipp/postscriptbarcode/wiki/Options-Reference


#### Safe Argument Passing

Pass arguments to BWIPP in an injection-proof way that does not allow users to invoke arbitrary PostScript commands by means of un-escaped `)` or otherwise.

The best way is to "hexify" the data, options and encoder string data in your output, for example:

```
0 0 moveto
<3032333435363733>                          <-- Instead of (02345673)
<696e636c75646574657874>                    <-- Instead of (includetext)
<65616e38> cvn                              <-- Instead of /ean8
/uk.co.terryburton.bwipp findresource exec
```

Example Python:

```python
import binascii, textwrap
def hexify(input):
  return textwrap.TextWrapper(subsequent_indent=' ', width=72). \
    fill('<' + binascii.hexlify(string) + '>')
```

Example Perl:

```perl
sub hexify {
  return '<'.(join "\n ", unpack '(A72)*', unpack 'H*', shift).'>';
}
```

#### VM Allocation Mode

Invoke the encoders in local VM allocation mode, which is the default. In global mode, the data and options must also be in global VM, since PostScript does not permit a string in local VM to be stored in a dictionary in global VM. If an encoder raises an error, the allocation mode is local on return, as for any PostScript error.

#### Reading back the drawn dimensions

A frontend that renders symbols at physical dimensions (with [**strictspec** or **loosespec**](Symbol-Dimensions)) can ask the renderer to report the dimensions that it draws the symbol at, for example to state the X-dimension that a bitmap actually achieves after [**gridfit**](Symbol-Dimensions#gridfit) has snapped modules to whole pixels.

Define an empty dictionary named `uk.co.terryburton.bwipp.report` where it can be found on the dictionary stack, draw the symbol, and read the dictionary:

```
/uk.co.terryburton.bwipp.report 8 dict def
0 0 moveto
(9520123456788) (strictspec gridfit griddpi=300) /ean13
/uk.co.terryburton.bwipp findresource exec
uk.co.terryburton.bwipp.report { exch =only ( ) print = } forall
```

The dictionary receives the following keys, with dimensions in millimetres:

| Key           | Value                                                                                             | Present                                                                   |
|---------------|---------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------|
| `xdim`        | The X-dimension drawn, after any grid-fitting                                                     | In a physical specification mode                                          |
| `ydim`        | The height of a module drawn, or for MaxiCode the distance between rows                           | For 2D, stacked and composite symbols, in a physical specification mode   |
| `hdim`        | The bar height drawn, from the baseline to the top of the tallest bar                             | For linear symbols, in a physical specification mode                      |
| `hnom`        | The bar height that the specification calls for at the magnification drawn, measured as `hdim` is | When the specification defines a height, in a physical specification mode |
| `xmin`        | The minimum X-dimension permitted by the specification or AST                                     | When a minimum applies                                                    |
| `xmax`        | The maximum X-dimension permitted by the specification or AST                                     | When a maximum applies                                                    |
| `fallback`    | The name of the error that strictspec would have raised, e.g. `/bwipp.renderNeedXnom`             | When loosespec drew without the specification                             |
| `fallbackmsg` | The message of that error, saying why the specification could not be applied                      | With `fallback`                                                           |
| `checkdigit`  | The check characters that BWIPP added on the user's behalf, e.g. `(8)`                            | When a short input was completed, or for **includecheck**                 |
| `samparity`   | The Structured Append parity of the data encoded, e.g. `133`                                      | For QR Code and the encoders based on it                                  |
| `version`     | The version of the symbol, e.g. `(2)` for QR Code or `(18x18)` for Data Matrix                    | For QR Code, Data Matrix, MicroPDF417, Code One, Grid Matrix and Han Xin  |
| `eclevel`     | The error correction level, after any raise, e.g. `(M)` for QR Code                               | For QR Code, PDF417, Grid Matrix, Han Xin and Ultracode                   |
| `mask`        | The mask applied, e.g. `3`                                                                        | For QR Code except rMQR, Han Xin and DotCode                              |
| `columns`     | The number of columns, e.g. `4`                                                                   | For PDF417, DotCode, Ultracode, Codablock and Data Strip                  |
| `rows`        | The number of rows, e.g. `10`                                                                     | For the above, and for Code 16K and Code 49                               |
| `format`      | The Aztec Code format, e.g. `(compact)`                                                           | For Aztec Code, except Aztec Mesas                                        |
| `layers`      | The number of Aztec Code layers, e.g. `2`                                                         | For Aztec Code, except runes                                              |
| `mode`        | The MaxiCode mode, e.g. `4`                                                                       | For MaxiCode                                                              |
| `ccversion`   | The version of the 2D component, e.g. `(b)`                                                       | For composite symbols                                                     |
| `cccolumns`   | The number of columns of the 2D component, e.g. `4`                                               | For composite symbols                                                     |

No dimensions are recorded when no physical specification mode is requested, so a dictionary without them means that the symbol was drawn at the default dimensions by request, whereas `fallback` means that loosespec was requested but the specification could not be applied. Under loosespec an `xdim` outside `xmin` and `xmax` shows that the symbol is drawn outside the permitted range. An `hdim` below `hnom`, which an explicit **hdim** gives, shows that the bars are shorter than specified; compare them with a tolerance, since both carry the rounding of real arithmetic.

The `samparity` of QR Code is the XOR of the bytes of the data, including any AIM application indicator after FNC1 in second position, with any FNC1 that is a field separator counted as GS. A frontend that splits a message across a Structured Append sequence can encode the whole message, or each part, and combine the reported parities by XOR to give the **samparity** for every symbol of the sequence.

The keys from `version` to `cccolumns` are the choices that the encoder made, or that the user gave, in the form of the options that select them: put into the options dictionary in place of any values given for the same options, they reproduce the symbol, so that a frontend can fix the appearance of a symbol that it first generated with automatic choices. A composite symbol records the choices of its 2D component as `ccversion` and `cccolumns`, which are the options of the composite encoders, rather than those of PDF417 or MicroPDF417.

Check characters that a symbology always carries, such as those of Code 128, HIBC and POSTNET, are not reported as `checkdigit`, since the user could neither supply nor omit them.

The dimensions assume that the coordinate system has not been scaled before drawing. Use a fresh dictionary for each symbol: when several symbols are drawn with one dictionary, each key holds the value of the last symbol to record it.

#### Generating images with quiet zones

Frontends often need to render an image file (vector or bitmap) whose extent includes the barcode's quiet zone. A dependable method takes two passes with Ghostscript:

1. Draw the symbol on Ghostscript's `bbox` device to measure it. To include the quiet zone, set `default_backgroundcolor` to `FFFFFF` in the global context and set the device's `/WhiteIsOpaque` to `true`; to crop to the marks, do neither. Set the device's `/PageOffset` far enough to put the whole symbol in the first quadrant, which the device requires.
2. Draw the symbol again on the output device, with a page the size of the measured box and the origin translated by the page offset less the box's lower-left corner. For vector output, fill the page with white first so that the background is opaque.

Pass the data and options as hex strings to avoid PostScript escaping. When **gridfit** is used without a **griddpi**, set `default_griddpi` in the global context to the output device's resolution in both passes; otherwise each pass snaps to its own device's grid and the measured box does not fit the drawing.

[`contrib/development/make_image.sh`](https://github.com/bwipp/postscriptbarcode/blob/master/contrib/development/make_image.sh) in the BWIPP repository implements this for PNG, PNM, EPS, PDF and SVG output, and serves as a working example.
