{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}
module Main (main) where

import Data.Aeson
import qualified Data.Text.Lazy as TL
import Data.Time.Clock
import Web.Scotty
import Network.Wai.Middleware.RequestLogger


data TeamType = TeamType {code :: String, description :: String} deriving Show


instance ToJSON TeamType where
  toJSON TeamType{..} = object [
    "code"        .= code,
    "description" .= description ]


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

  -- TODO: Recommended Progression
  --
  -- 1. Start with plain IO: Wire up your web framework (like Scotty or Servant) and get a single JSON endpoint working
  --    in IO just to understand routing and serialization (aeson).
  -- 2. Introduce AppM: Define a newtype AppM a = AppM (ReaderT Env IO a) where Env holds your database connection pool
  --    or configuration.
  -- 3. Add custom capability typeclasses: Once ReaderT feels comfortable, try writing a small typeclass
  --    (like class Monad m => UserRepo m where ...) to see how Haskell decouples business logic from database I/O—this
  --    is the exact problem modern effect systems solve for you later.

  get "/teamTypes" $ do
    let club     = TeamType { code = "c", description = "Clube" }
    let national = TeamType { code = "s", description = "Seleção" }
    json [club, national]