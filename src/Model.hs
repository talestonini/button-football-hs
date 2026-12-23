{-# LANGUAGE DeriveGeneric, DeriveAnyClass #-}

module Model
( Id
, Code
, TeamType(..)
) where

import Data.Aeson
import Data.Int (Int64)
import Database.SQLite.Simple
import GHC.Generics


type Id   = Int64
type Code = String


data TeamType = TeamType {
  id          :: Id,
  code        :: Code,
  description :: String }
  deriving (Eq, Show, Generic, FromJSON, ToJSON, FromRow, ToRow)
