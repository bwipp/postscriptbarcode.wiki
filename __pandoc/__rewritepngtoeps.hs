#!/usr/bin/env runhaskell
{-# LANGUAGE OverloadedStrings #-}

-- rewritepngtoeps.hs

import Text.Pandoc.JSON
import Data.Text (Text,unpack,pack)
import System.FilePath

main = toJSONFilter rewritepngtoeps

rewritepngtoeps :: Inline -> [Inline]
rewritepngtoeps ( Image attr txt (url,title) ) = [ ( Image attr txt (rewritefile url,title) ) ]
rewritepngtoeps x = [x]

rewritefile :: Text -> Text
rewritefile filename = pack ( replaceExtension (unpack filename) ".eps" )

