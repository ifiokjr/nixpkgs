{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261204.5690";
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
    "darwin-arm64" = "sha256-hJiO3gO3iZojfSeBONcet7zc2yPx4iyPRdP1uX6vlj4=";
    "linux-arm64" = "sha256-GcdqmhrQXdcD3cutECv+hIrYhz9GX2slQAfnqi11LlI=";
    "linux-x64" = "sha256-/9A2v8px4bX7gSSucvWxci/u8mkeelgTQMZa/tl3JI4=";
  };
}
