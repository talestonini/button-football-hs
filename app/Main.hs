{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import Web.Scotty
import Network.Wai.Middleware.RequestLogger


main :: IO ()
main = scotty 3000 $ do
  -- Add any WAI middleware, they are run top-down.
  middleware logStdoutDev

  get "/" $ text "foobar"