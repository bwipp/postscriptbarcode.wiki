#!/usr/bin/env runhaskell
{-# LANGUAGE OverloadedStrings #-}

-- rewriteshieldstonull.hs

import Text.Pandoc.JSON
import Data.Text (Text,cons,isPrefixOf,toLower)

main = toJSONFilter rewriteshieldstonull

rewriteshieldstonull ( Link lattr [ Image attr txt (url,title) ] target ) =
  case () of
    _ | isPrefixOf "https://img.shields.io/" url -> []
      | otherwise                                -> [ ( Link lattr [ Image attr txt (url,title) ] target ) ]

rewriteshieldstonull x = [x]

