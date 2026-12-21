{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.18-nightly.20261221.6559";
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
    "darwin-arm64" = "sha256-l8IfpJ/jPMq+vb9N6ePu62CNp7ICgw9hzuB5z3QeIao=";
    "linux-arm64" = "sha256-YfqmrbJTH0VPn/6dfuRLYKxTiOscqxCBdXsY8o1jrmo=";
    "linux-x64" = "sha256-IZx26Q5MEHcDse9/o4jjmp7hnvfSx3XPz7mfW1LU2ns=";
  };
}
