{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261205.5748";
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
    "darwin-arm64" = "sha256-EYppNA27ACwGqwqOOlSQzIZfg1ET0zcIE+7Z6Y33AXw=";
    "linux-arm64" = "sha256-9Rpy44VFFQYwmcw+bhK7iouRKz96ENPkCEVlp4byhs4=";
    "linux-x64" = "sha256-m5Bw1aCA0SeIUmIHUFdIaJELlLKOL3l1VDYo4SntwRA=";
  };
}
