{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.19-nightly.20261231.7058";
in
# Nightly channel of the same self-contained CLI archive. Both packages install
# `bin/t3`, matching the other version tracks in this repo (pnpm-10/pnpm-11,
# melos_6/melos_7/melos_8): install one of them, not both.
import ../t3code/package.nix {
  inherit
    lib
    stdenv
    fetchurl
    autoPatchelfHook
    ;
  channel = "nightly";
  overrideVersion = version;
  t3codeHashes = {
    "darwin-arm64" = "sha256-DLN4YGJRi0g/vE/owwK+lgEV7eFw0eWxm4ydbTe2/c0=";
    "linux-arm64" = "sha256-3DjPhD7B46OhNF0eUaipe1krQ8vZBHbA9Au+rtBsQrc=";
    "linux-x64" = "sha256-HIavCaxE2xF+eZlKK/4k46BtGLxwW4n65dtn1VL7CFA=";
  };
}
