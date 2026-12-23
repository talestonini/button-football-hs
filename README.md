# Button Football

## Dev Run

    cabal clean
    cabal build
    cabal run


## Documentation for external libraries in the HLS

Unpack the library, eg:

    cabal unpack wai

Include the library in the list of `packages:` in `cabal.project`, then make sure the HLS picked up the changes.
(Reloading the IDE is a way to do that, but it looks like the HLS automaticaly picks up changes to `cabal.project`).
You should now be able to hover over external code and find the link to the corresponding Hackage documentation.


## Utils

- Sometimes you need `--lib` to install dependencies:

    cabal install wai warp --lib

- Navigation on the documentation window that comes up on code-hovering: I configured `Ctrl g + Ctrl h` to focus on the
hovering window.  In VSCode shortcuts, search for "show or focus hover".

- Install `hspec-discover` globally:

    cabal install hspec-discover --overwrite-policy=always
