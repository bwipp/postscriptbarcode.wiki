#!/usr/bin/env runhaskell
-- rewritepngtoeps.hs
import Text.Pandoc.JSON
import System.FilePath

main = toJSONFilter rewritepngtoeps

rewritepngtoeps :: Inline -> [Inline]
rewritepngtoeps ( Image txt (url,title) ) = [ ( Image txt (rewritefile url,title) ) ]
rewritepngtoeps x = [x]

rewritefile :: String -> String
rewritefile filename = replaceExtension filename ".eps"

