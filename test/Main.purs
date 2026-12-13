module Test.Main where

import Prelude

import Data.Either (isLeft)
import Effect (Effect)
import Effect.Exception (try)
import Partial (crash, crashWith)
import Partial.Unsafe (unsafeCrashWith, unsafePartial)
import Test.Assert (assert, assertEqual)

f :: Partial => Int -> Int
f 0 = 42
f _ = crashWith "f: partial function"

g :: Partial => Int -> Int
g 1 = 99
g _ = crash

main :: Effect Unit
main = do
  assertEqual { actual: unsafePartial (f 0), expected: 42 }
  assertEqual { actual: unsafePartial (g 1), expected: 99 }

  resCrashWith <- try (pure unit >>= \_ -> pure (unsafePartial (f 1)))
  assert (isLeft resCrashWith)

  resCrash <- try (pure unit >>= \_ -> pure (unsafePartial (g 2)))
  assert (isLeft resCrash)

  resUnsafeCrash <- try (pure unit >>= \_ -> pure (unsafeCrashWith "boom" :: Int))
  assert (isLeft resUnsafeCrash)
