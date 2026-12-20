{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.18-nightly.20261220.6504";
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
    "darwin-arm64" = "sha256-ZEMrSgE+zTQOScFCpLwkjkqOsfXQcWdVTZQ0GCNoKnU=";
    "linux-arm64" = "sha256-9pVfwQDWR9aHMcCMf6tp7KqtSCB4pltYLJK2hefpkHY=";
    "linux-x64" = "sha256-cL7YU0dq/58PV0ODIl5woGDW4nw+nGjmaBfO2P2FDwk=";
  };
}
