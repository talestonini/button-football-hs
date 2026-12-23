module ServiceSpec (spec) where

import Config
import Model
import Service
import Test.Hspec

env :: Env
env = Env "sqlite/buttonfootball.sqlite"

spec :: Spec
spec = do
  describe "The service layer" $ do
    it "can get Team Types" $ do
      tts <- myIOf (teamTypes Nothing) env
      length tts `shouldBe` 2

    it "can get a Team Type by code" $ do
      tts <- myIOf (teamTypes $ Just "c") env
      case tts of
        []       -> expectationFailure "empty response from service"
        (tt:tts) -> tt `shouldBe` TeamType 1 "c" "Clube"
