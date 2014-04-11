There are a number of frontends to BWIPP that vary in terms of the functionality that they expose and the way that they express this through their API or GUI, etc.

It would be nice to unify some of these projects but in the meantime this document attempts to provide some guidelines to apply when developing something that places BWIPP in the hands of developers and users.

To complete...

**Contact the developer of BWIPP whilst you're still experimenting**

I'm [Terry Burton](https://github.com/terryburton). I'm usually friendly and will try not to insist on my own way. It's you that will end up supporting your creation after all so I want you to be happy with it, but it will help everyone if there is some consistency between your code and the next person's.

**Pass your arguments to BWIPP in an injection-proof way**

Hexify the data, options and encoder string input to BWIPP to prevent PostScript injection by means of unescaped ")" or otherwise.

```python
import binascii, textwrap
string = 'test testtesttesttest test test testtesttest test \n sdfojsodfj oij 3240987u098rusipdjf948325u test'
wrapper=textwrap.TextWrapper(subsequent_indent=' ', width=72)
print wrapper.fill('<' + binascii.hexlify(string) + '>')
```

```perl
sub hexify {
  return join "\n ", unpack '(A72)*', unpack 'H*', shift
}
```

**Point your users at the BWIPP symbologies and options references**

The reference is written these in a way that is fairly environment agnostic but if you have any idea or want to improve them then please contribute.

  * https://github.com/bwipp/postscriptbarcode/wiki/Symbologies-Reference
  * https://github.com/bwipp/postscriptbarcode/wiki/Options-Reference

**Also read**

http://wiki.scribus.net/canvas/Barcode_Plugin_Development