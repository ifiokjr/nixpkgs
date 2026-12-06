{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.15-nightly.20261206.5799";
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
    "darwin-arm64" = "sha256-RETabO9pyZYMiGu88Pz5bRF5pJrarKWjlHDcEC9DwYY=";
    "linux-arm64" = "sha256-smXtA+uaqSRtytMubqLG0Y3m+7N4T/RdbFo0feagO3c=";
    "linux-x64" = "sha256-aYSZPuuQ33BC1n8Zkgv5fIjh4sSB+6kFtpAiuwTQya8=";
  };
}
