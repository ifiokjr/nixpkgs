{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.18-nightly.20261223.6656";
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
    "darwin-arm64" = "sha256-XaklIDx1V0kH2yD24/+eua+1zm6mcv6WtHdZppPCWHQ=";
    "linux-arm64" = "sha256-p4WF3muMP2gQeb529E8r7FsvRh8WdVR9qTJNnf18IQk=";
    "linux-x64" = "sha256-CH2PjktunWtSuvXSadh0dsqmhR7ifeVbxSlJ/ISOVDk=";
  };
}
