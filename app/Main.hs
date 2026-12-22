{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Config
import qualified Data.Text.Lazy as TL
import Data.Time.Clock
import Network.HTTP.Types (status200)
import Network.Wai.Middleware.RequestLogger
import Service
import Web.Scotty


main :: IO ()
main = scotty 3000 $ do
  let env = Env "sqlite/buttonfootball.sqlite"

  -- Add any WAI middleware, they are run top-down:
  middleware logStdoutDev

  get "/health" $
    status status200

  get "/time" $ do
    -- Run an IO action using liftIO:
    now <- liftIO (getCurrentTime)
    liftIO $ putStrLn ("Handled request at: " ++ show now)
    -- Return the result using an ActionM helper:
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
    code <- queryParamMaybe "code"
    tts  <- liftIO $ myIOf (teamTypes code) env
    json tts
