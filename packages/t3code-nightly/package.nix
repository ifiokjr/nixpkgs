{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261129.5438";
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
    "darwin-arm64" = "sha256-xlfWxcgcE+vOahqwyy+1OSf2BHMhcyZhlEbOdqliiLY=";
    "linux-arm64" = "sha256-+A3o3oRVGsjZ0b0WxkCvevqVKaTrK47RLnk36jtu9XA=";
    "linux-x64" = "sha256-kVdmavQf0OnffHcE2T02mk+VIW/edleOfgF6UnkU5Gk=";
  };
}
