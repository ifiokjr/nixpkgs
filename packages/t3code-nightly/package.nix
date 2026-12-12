{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.16-nightly.20261212.6093";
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
    "darwin-arm64" = "sha256-3wwcgeIx1Getg80K3NnKnhet5iudGbZzJlGA65AsnCE=";
    "linux-arm64" = "sha256-NFeK2wWCsbmpIuQo3fUGJQzzJoaYGpvhBOBSLrlgnic=";
    "linux-x64" = "sha256-CjjQ/hpGlEbViN7kcyYgoAy950tp1Y/p5P5alUV898s=";
  };
}
