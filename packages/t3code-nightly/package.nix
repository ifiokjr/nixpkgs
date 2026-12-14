{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.17-nightly.20261214.6183";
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
    "darwin-arm64" = "sha256-zLNJLFotx8wKD7NhCqgDxzec/yTuDr0rvX+sfx9nj8Y=";
    "linux-arm64" = "sha256-IZ6SmBlLAITOqj5tQiabuFpudZbBofFVB0AJdJFP8Y8=";
    "linux-x64" = "sha256-83fr2rlaleIFTzYGK/tkVLd5w+lHp1pP9DaKidXF60E=";
  };
}
