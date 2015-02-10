#!/usr/bin/env runhaskell
-- delink.hs
import Text.Pandoc.JSON
import Data.Char

main = toJSONFilter delink

delink :: Inline -> [Inline]
delink ( Link txt ('#':url,title) ) = [ ( Link txt ("#"++url,title) ) ]
delink ( Link txt ('h':'t':'t':'p':':':url,title) ) = [ ( Link txt ("http:"++url,title) ) ]
delink ( Link txt (url,title) ) = [ ( Link txt ("#" ++ map toLower url,title) ) ]
delink x            = [x]
