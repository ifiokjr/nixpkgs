{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.19-nightly.20270102.7157";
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
    "darwin-arm64" = "sha256-FyVu9rnT9YQhub3n07XBbDb4ngNmMrxm12BtI3toN7o=";
    "linux-arm64" = "sha256-cm7cMgYHrHq/WBNMB/yoVCxB0L/mv5DglNFbEs7ihJQ=";
    "linux-x64" = "sha256-g/M+EO8rypru9F3GbSG1Ii3NWzgFwUKPf+eFyb8Ijas=";
  };
}
