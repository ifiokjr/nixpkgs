{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.19-nightly.20261230.7005";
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
    "darwin-arm64" = "sha256-B36JS+cq9gM+lcUCqkD0A6YwFAUMhKEoxRgSTnbBlE0=";
    "linux-arm64" = "sha256-MMVauT5i7u4H2mNaMiQUKi0lSczZvm3w6mF6wyzjULI=";
    "linux-x64" = "sha256-LcjgXlLl/2HWXlrpFaihwxKRxwViEfCKsBfRhmq10Oc=";
  };
}
