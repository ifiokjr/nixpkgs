{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261216.6303";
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
    "darwin-arm64" = "sha256-37cfLwUfl60qgQlZ6H8qsYSn+C1Is0ARhsqfSCovebk=";
    "linux-arm64" = "sha256-Sz4g3qYGJK87icsHseAu7QAcHjUZnavYX/w6CoiMjU4=";
    "linux-x64" = "sha256-pb429nVJGyaqPUn5XlsIQmgNJ8BiUZmkO+m3+Z/ONRI=";
  };
}
