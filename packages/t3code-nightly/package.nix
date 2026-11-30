{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261130.5492";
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
    "darwin-arm64" = "sha256-A0HuApJPmgQ94/lxVbwrlTxSVR+lwGLQp97b0TYokBw=";
    "linux-arm64" = "sha256-F2hLwvlPr8gEExVuw6gY3aknIrrUoL1iY7Dl6w02vDM=";
    "linux-x64" = "sha256-xmrlr8rM6TYPX2FVdrMK3zKUIK5XM8Bf/QrA6/JcPGw=";
  };
}
