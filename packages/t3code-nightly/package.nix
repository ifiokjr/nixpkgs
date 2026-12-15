{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261215.6253";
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
    "darwin-arm64" = "sha256-XS7RFmJy+lcH9UueoGaNxYo0+li3/lzFV8ZGUijSvTk=";
    "linux-arm64" = "sha256-LKcGjbOMHNIfhWiViA5DSs441JEukyzsaNSqKm80VPQ=";
    "linux-x64" = "sha256-Xuy1NQth8jRjzqGVbMSvrDjK4XYpP9ZRkjg1XCrzFwI=";
  };
}
