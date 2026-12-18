{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261218.6399";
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
    "darwin-arm64" = "sha256-9EBbtsHhScZqmQCbLXINKpoDihJeCF44+uSV3aFe0/s=";
    "linux-arm64" = "sha256-irzsoXwRm//MGHWkFdAcwU+++NO6gfo3Dux8d1Y2pmw=";
    "linux-x64" = "sha256-UbL5gFIBChxKDfsS3WujAeZA64WgrfXPLUrdjwzsl5A=";
  };
}
