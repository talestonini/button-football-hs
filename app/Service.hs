{-# LANGUAGE OverloadedStrings #-}

module Service
( teamTypes
) where

import Config
import Database.SQLite.Simple
import Model


allTeamTypes :: Ctx [TeamType]
allTeamTypes env = withConnection (sqliteFile env) $ \conn -> do
  tts <- query_ conn "SELECT id, code, description FROM team_type" :: IO [TeamType]
  return tts 


teamTypes :: Maybe Code -> Ctx [TeamType]
teamTypes Nothing env = allTeamTypes env
-- Evolution of code readability:
-- teamTypes (Just c) env = pure (filter (\tt -> code tt == c)) <*> allTeamTypes env
-- teamTypes (Just c) env = (filter (\tt -> code tt == c)) <$> allTeamTypes env
teamTypes (Just c) env = do
  tts <- allTeamTypes env
  return $ filter (\tt -> code tt == c) tts
