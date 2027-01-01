{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.19-nightly.20270101.7111";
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
    "darwin-arm64" = "sha256-FT7NcplAGLXRKmbv9vG6HfE+aNB/cl2PLC8p1ZuAtEw=";
    "linux-arm64" = "sha256-eyINoLvM7UPMUlXqXNl6puxU9TjWaAs5/LHtGjYTpJQ=";
    "linux-x64" = "sha256-Zp5YgLSFx+GpvZjCZzhrGhNurIgbgkSD2Oj7C2mHIrs=";
  };
}
