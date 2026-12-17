{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261217.6347";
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
    "darwin-arm64" = "sha256-QZ2MgVRP7lSlEv9mwYntIfRczD9xccAegoOYUZfmkmQ=";
    "linux-arm64" = "sha256-TpxehtVy4Qgv9FhH0bhgOLxqeN1ozKs2DBwFWPmU7OY=";
    "linux-x64" = "sha256-HugVSmJYK7L8Hy7HBdLZ/xo6mcvl8KH3VA3jN91u+ek=";
  };
}
