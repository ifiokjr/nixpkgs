{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.18-nightly.20261222.6600";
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
    "darwin-arm64" = "sha256-BmKaVEd8rQ52aXWzaxN8RnOnKMXS/AfLndduz9z4HXE=";
    "linux-arm64" = "sha256-iqMMHccfKLFn8BGUx8AwSPmvhIopmdgdMjHK4C8f/z4=";
    "linux-x64" = "sha256-DP2/3zhFKZSRWCmUxiPG06LOKppEjN7dmP08fpistdI=";
  };
}
