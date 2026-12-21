{-# LANGUAGE OverloadedStrings #-}
module Service
( teamTypes
) where

import Database.SQLite.Simple
import Model


type Code = String


allTeamTypes :: IO [TeamType]
allTeamTypes = withConnection "sqlite/buttonfootball.sqlite" $ \conn -> do
  tts <- query_ conn "SELECT id, code, description FROM TEAM_TYPE" :: IO [TeamType]
  return tts 


teamTypes :: Maybe Code -> IO [TeamType]
teamTypes Nothing  = allTeamTypes
-- teamTypes (Just c) = pure (filter (\tt -> code tt == c)) <*> allTeamTypes
-- teamTypes (Just c) = (filter (\tt -> code tt == c)) <$> allTeamTypes
teamTypes (Just c) = do
  tts <- allTeamTypes
  return $ filter (\tt -> code tt == c) tts
