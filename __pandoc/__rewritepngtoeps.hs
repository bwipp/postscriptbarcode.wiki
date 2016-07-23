#!/usr/bin/env runhaskell
-- rewritepngtoeps.hs
import Text.Pandoc.JSON
import System.FilePath

main = toJSONFilter rewritepngtoeps

rewritepngtoeps :: Inline -> [Inline]
rewritepngtoeps ( Image attr txt (url,title) ) = [ ( Image attr txt (rewritefile url,title) ) ]
rewritepngtoeps x = [x]

rewritefile :: String -> String
rewritefile filename = replaceExtension filename ".eps"

