#!/usr/bin/env runhaskell
-- rewriteshieldstonull.hs
import Text.Pandoc.JSON
import Data.Char

main = toJSONFilter rewriteshieldstonull

rewriteshieldstonull :: Inline -> [Inline]
rewriteshieldstonull ( Link lattr [ Image attr txt ('h':'t':'t':'p':'s':':':'/':'/':'i':'m':'g':'.':'s':'h':'i':'e':'l':'d':'s':'.':'i':'o':'/':url,title) ] target ) = [ ]
rewriteshieldstonull x = [x]


-- rewritewikilinks ( Link attr txt ('#':url,title) ) = [ ( Link attr txt ("#"++url,title) ) ]
