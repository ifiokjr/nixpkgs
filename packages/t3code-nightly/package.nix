{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.16-nightly.20261211.6042";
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
    "darwin-arm64" = "sha256-nolaL5Cs5J3aKYluMvwfpM3eAMG7YQO+3diofOfDnNk=";
    "linux-arm64" = "sha256-UijiiFp2wPTIn1rivwsSZZfwJPl6/NWvBOTQWwet/jM=";
    "linux-x64" = "sha256-ZRqTZf/NM2cM4ZHmOlB9xBXVivAgT+nMFEqj8AVzX1s=";
  };
}
