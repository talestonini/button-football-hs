{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import Network.Wai
import Network.HTTP.Types
import Network.Wai.Handler.Warp (run)


app :: Application
app request respond = respond $ case rawPathInfo request of
  "/hello" -> hello
  _        -> notFound
  

hello :: Response
hello = responseLBS
  status200
  [("Content-Type","test/plain")]
  "Hello, Web!"


notFound :: Response
notFound = responseLBS
  status404
  [("Content-Type","text/plain")]
  "404 - Not Found"


main :: IO ()
main = do
  putStrLn $ "http://localhost:8080/"
  run 8080 app
