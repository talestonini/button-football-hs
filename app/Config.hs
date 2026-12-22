module Config
( MyIO(..)
, Env(..)
, getEnv
, liftIO
) where

import Control.Monad.IO.Class (MonadIO(..))


data Env = Env {
  sqliteFile :: String
}


-- 1. The wrapper around a function taking Env and returning an IO action:
newtype MyIO a = MyIO { myIOf :: Env -> IO a }


-- 2. Functor: apply a pure function `f` to the eventual retul inside IO:
instance Functor MyIO where
  fmap f (MyIO x) = MyIO $ \env -> fmap f (x env)


-- 3. Applicative: lift pure values and combine two MyIO actions sharing the same env:
instance Applicative MyIO where
  pure x = MyIO $ \_ -> pure x
  MyIO ff <*> MyIO fx = MyIO $ \env -> ff env <*> fx env


-- 4. Monad: the core plumbing!  Pass the SAME `env` to the first action,
--           get its result `a`, and pass the SAME `env` to the next action `f a`:
instance Monad MyIO where
  MyIO x >>= f = MyIO $ \env ->
    -- we want the `a`, so that we can run `f a` and get `MyIO b`, then apply env to it and get `IO b`
    -- x has type `Env -> IO a`, so apply env to x and get `IO a`:
    let iox = x env
    in do
      -- get the val inside the `IO a` (ie, the resulting value of the IO action):
      ioxval <- iox
      -- `f a` is of type `MyIO b`, but we need `IO b`, so apply it to runApp and get `Env -> IO b`,
      -- then apply env to it and get the final `IO b`:
      myIOf (f ioxval) env


-- 5. MonadIO: lets you run regular IO (like SQLite queries or getCurrentTime inside MyIO):
instance MonadIO MyIO where
  liftIO io = MyIO $ \_ -> io


-- 6. The "implicit getter": retrieved the hidden env at any depth in the call stack:
getEnv :: MyIO Env
getEnv = MyIO $ \env -> pure env
