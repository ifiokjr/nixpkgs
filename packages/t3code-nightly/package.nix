{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.15-nightly.20261207.5851";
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
    "darwin-arm64" = "sha256-0dm1m6Xpt2U9FbqXK3TyNXh02bJ29Z9FugIi5gHTHJY=";
    "linux-arm64" = "sha256-7Zl2splN3bwPgcoF6D16eYjrAbnU67tUC/CWrKCAG+s=";
    "linux-x64" = "sha256-4dKzQGa2nSBuSCPDSbFEKr5ZIjm8w0uwBYB5+heXXOE=";
  };
}
