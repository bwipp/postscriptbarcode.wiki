There are a number of frontends to BWIPP that vary in terms of the functionality that they expose and the way that they express this through their API or GUI, etc.

It would be nice to unify some of these projects but in the meantime this document attempts to provide some guidelines to apply when developing something that places BWIPP in the hands of developers and users.

To complete...

**Contact the developer of BWIPP whilst you're still experimenting**

I'm [Terry Burton](https://github.com/terryburton). I'm usually friendly and will try not to insist on my own way. It's you that will end up supporting your creation after all so I want you to be happy with it, but it will help everyone if there is some consistency between your code and the next person's.

**Safely pass your arguments to BWIPP in an injection-proof way**

Hexify the data, options and encoder string input to BWIPP to prevent PostScript injection by means of un-escaped `)` or otherwise.

**Not** like this:

```
0 0 moveto
(02345673)
(includetext)
/ean8
/uk.co.terryburton.bwipp findresource exec
```

But like this:

```
0 0 moveto
<3032333435363733>
<696e636c75646574657874>
<65616e38> cvn
/uk.co.terryburton.bwipp findresource exec
```

Python:

```python
import binascii, textwrap
def hexify(input):
  return textwrap.TextWrapper(subsequent_indent=' ', width=72). \
    fill('<' + binascii.hexlify(string) + '>')
```

Perl: 

```perl
sub hexify {
  return join "\n ", unpack '(A72)*', unpack 'H*', shift;
}
```

**Point your users at the BWIPP symbologies and options references**

The reference is written these in a way that is fairly environment agnostic but if you have any idea or want to improve them then please contribute.

  * https://github.com/bwipp/postscriptbarcode/wiki/Symbologies-Reference
  * https://github.com/bwipp/postscriptbarcode/wiki/Options-Reference

**Locating the resource**

Consider allowing the location of the `barcode.ps` file to be configured by the user so that non-admins users can provide a local version and distributions that deprecate bundled libraries can provide a separately packaged version.

In any case, use the following search order to locate the `barcode.ps` resource:

  1. `[%USER_SPECIFIED_LOCATION%]`
  2. `~/.[%APP_RC_DIRECTORY%]` (a user's own replacement)
  3. `[%APP_INSTALL_DIR%]` (a version you have bundled)
  4. `/usr/share/postscriptbarcode` (Fedora's postscriptbarcode package)
  5. `/usr/share/libpostscriptbarcode` (Debian's libpostscriptbarcode package)

**Also read**

http://wiki.scribus.net/canvas/Barcode_Plugin_Development