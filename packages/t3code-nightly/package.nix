{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.19-nightly.20261228.6952";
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
    "darwin-arm64" = "sha256-KF5rBRrVVTxVu/HZGFioikpv0y2+DVLIwEJEqXwLT/4=";
    "linux-arm64" = "sha256-bzAwvxS4N7/v3oQ8fibO6cqFqmOpulcFND6wRXFTKYI=";
    "linux-x64" = "sha256-bYQkW9Qku8yDHDZrDZa9F5cmlef2ZNKHEDjCjJDdtls=";
  };
}
