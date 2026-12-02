{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261202.5597";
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
    "darwin-arm64" = "sha256-EvDxtFKb8I9C9zX/U1IdljAdpz6+sJkr7nVAVmgMNgw=";
    "linux-arm64" = "sha256-P4q4r+xVa43tf41gSKlN30LawWyI1W4udOkAPXQ3Rq8=";
    "linux-x64" = "sha256-NSbvBZ1/9IkpPO++Dm/OZcl1cM8zzLqh6I+FCR4nd+I=";
  };
}
