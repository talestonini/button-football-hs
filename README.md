# Button Football

## Dev Run

    cabal clean
    cabal build
    cabal run


## Documentation for external libraries in the HLS

Unpack the library, eg:

    cabal unpack wai

Include the library in `cabal.project`'s `packages:` list, then reload the HLS (restart the IDE).  You should now be
able to hover over external code and find the link to the corresponding Hackage documentation.


## Utils

    cabal install wai warp --lib