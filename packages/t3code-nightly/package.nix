{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261129.5452";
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
    "darwin-arm64" = "sha256-n9bkGDMNejUe0eqPdAGjYuPHUeQeS87SUv3sGDKQa10=";
    "linux-arm64" = "sha256-mjjo4p9nWERnut6SDX5+nWKmpLMgmBIH9UORozi36vE=";
    "linux-x64" = "sha256-IovvN356c8up+/YxZG7vO5IxSaAC6d8rb+8ZxnMCD4c=";
  };
}
