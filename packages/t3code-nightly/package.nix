{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.16-nightly.20261209.5954";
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
    "darwin-arm64" = "sha256-bhCCymbAZcZ4eP3y1u34pYXs7dzHcxdySvM/TQKMEY4=";
    "linux-arm64" = "sha256-YUA7+qQNGOjUONjUVzRWmQcbHObKtuMAEG5DnZn9HTk=";
    "linux-x64" = "sha256-Y9hv9qO7p0XwCNkrDnCQmDp1/0/C4iVMwhMcElizrGE=";
  };
}
