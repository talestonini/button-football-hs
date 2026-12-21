{-# LANGUAGE DeriveGeneric, DeriveAnyClass #-}

module Model
( Code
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
  deriving (Generic, FromJSON, ToJSON, FromRow, ToRow)
