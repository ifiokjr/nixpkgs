{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.15-nightly.20261208.5887";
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
    "darwin-arm64" = "sha256-xk0qCYNJxnMezuaX5A3hV5/BqN3RKB34RtcAnVwJf+A=";
    "linux-arm64" = "sha256-Bb535wJQNiU2P+lkvfEVM5mbTYyAgJzftBN1hdSdxpA=";
    "linux-x64" = "sha256-O3eyk9yepzFDF1fg3c6yo5KWEvyXvzztAP6TSqMPLVk=";
  };
}
