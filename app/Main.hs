{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import Web.Scotty
import Network.Wai.Middleware.RequestLogger

import qualified Data.Text.Lazy as TL
import Data.Time.Clock


main :: IO ()
main = scotty 3000 $ do
  -- Add any WAI middleware, they are run top-down.
  middleware logStdoutDev

  get "/" $ text "foobar"

  get "/time" $ do
    -- run an IO action using liftIO
    now <- liftIO (getCurrentTime)
    liftIO $ putStrLn ("Handled request at: " ++ show now)
    -- return the result using an ActionM helper
    text (TL.pack (show now))