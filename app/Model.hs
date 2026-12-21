{-# LANGUAGE DeriveGeneric, DeriveAnyClass #-}
module Model
( TeamType(..)
) where

import Data.Aeson
import Data.Int (Int64)
import Database.SQLite.Simple
import GHC.Generics


data TeamType = TeamType {
  id          :: Int64,
  code        :: String,
  description :: String }
  deriving (Generic, ToJSON, FromJSON)


instance FromRow TeamType where
  fromRow = TeamType <$> field <*> field <*> field


instance ToRow TeamType where
  toRow (TeamType a1 a2 a3) = toRow (a1, a2, a3)
