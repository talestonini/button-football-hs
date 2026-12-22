{-# LANGUAGE OverloadedStrings #-}

module Service
( teamTypes
) where

import Config
import Database.SQLite.Simple
import Model


allTeamTypes :: MyIO [TeamType]
allTeamTypes = do
  env <- getEnv
  liftIO $ do
    withConnection (sqliteFile env) $ \conn -> do
      tts <- query_ conn "SELECT id, code, description FROM team_type"
      return tts


teamTypes :: Maybe Code -> MyIO [TeamType]
teamTypes Nothing = allTeamTypes
-- Evolution of code readability:
-- teamTypes (Just c) = pure (filter (\tt -> code tt == c)) <*> allTeamTypes
-- teamTypes (Just c) = (filter (\tt -> code tt == c)) <$> allTeamTypes
teamTypes (Just c) = do
  tts <- allTeamTypes
  return $ filter (\tt -> code tt == c) tts
