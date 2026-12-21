{-# LANGUAGE DeriveGeneric, DeriveAnyClass #-}
module Model
( TeamType(..)
) where

import Data.Aeson
import GHC.Generics


data TeamType = TeamType {
  code        :: String,
  description :: String }
  deriving (Generic, ToJSON, FromJSON)