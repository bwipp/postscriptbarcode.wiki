#!/usr/bin/env runhaskell
{-# LANGUAGE OverloadedStrings #-}

-- rewritewikilinks.hs

import Text.Pandoc.JSON
import Data.Text (Text,cons,isPrefixOf,toLower)

main = toJSONFilter rewritewikilinks

rewritewikilinks :: Inline -> [Inline]

rewritewikilinks ( Link attr txt (url,title) ) =
  case () of
    _ | isPrefixOf "#" url      -> [ ( Link attr txt (url,title) ) ]
      | isPrefixOf "http:" url  -> [ ( Link attr txt (url,title) ) ]
      | isPrefixOf "https:" url -> [ ( Link attr txt (url,title) ) ]
      | otherwise               -> [ Link attr txt (cons '#' (toLower url),title) ]

rewritewikilinks x = [x]
