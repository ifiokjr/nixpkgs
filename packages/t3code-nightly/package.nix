{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261219.6451";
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
    "darwin-arm64" = "sha256-0FRglqhQd1hIbvEqpH7j65csbiHuUl2NSuQkZl3BTIE=";
    "linux-arm64" = "sha256-l8aw0AfCGD0/7pC4zz2ivgbSCfsuqp0FzOrvyJPgtaA=";
    "linux-x64" = "sha256-byZJHLxs4dO3hXjEzBNfS5JSXcantfGqEpCF2WVkFjA=";
  };
}
