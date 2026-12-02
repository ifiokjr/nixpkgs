{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261201.5580";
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
    "darwin-arm64" = "sha256-FOUEqqAZtMncf1Xr+nCRVn5qQXIk7bPfk/L0GBEzaJA=";
    "linux-arm64" = "sha256-q+xA28nlBObM4yuOwp5KaOcEB8dq+FbrLUcGKXXPfc8=";
    "linux-x64" = "sha256-Mawnouz7lVUZjfyISidGDlPu4JhjdDoJseGf5CmpVo8=";
  };
}
