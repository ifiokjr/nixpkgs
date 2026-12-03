{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261203.5637";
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
    "darwin-arm64" = "sha256-se2+1TMlsfuoPNL80eJNkPAt40wVEhbi+od/u+oJhX8=";
    "linux-arm64" = "sha256-v+Vt+lH3SdK+fjISMnNIpyvVkrS1IqXqoOiya5mcSiE=";
    "linux-x64" = "sha256-kjYPM7TtImR/ZgN6Sax7naXIei/nytolNX9RxGuS4FQ=";
  };
}
