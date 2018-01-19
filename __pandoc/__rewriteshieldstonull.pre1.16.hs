#!/usr/bin/env runhaskell
-- rewriteshieldstonull.hs
import Text.Pandoc.JSON
import Data.Char

main = toJSONFilter rewriteshieldstonull

rewriteshieldstonull :: Inline -> [Inline]
rewriteshieldstonull ( Image txt ('h':'t':'t':'p':'s':':':'/':'/':'i':'m':'g':'.':'s':'h':'i':'e':'l':'d':'s':'.':'i':'o':'/':url,title) ) = [ ]
rewriteshieldstonull x = [x]

