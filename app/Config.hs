module Config
( Ctx 
, createEnv
, sqliteFile
) where


data Env = Env {
  sqliteFile :: String
}


type Ctx a = Env -> IO a


createEnv :: Env
createEnv = Env "sqlite/buttonfootball.sqlite"
