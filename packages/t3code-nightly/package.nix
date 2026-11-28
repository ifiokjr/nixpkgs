{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.14-nightly.20261128.5385";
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
    "darwin-arm64" = "sha256-44YgqLJKQ5ahH2pYvFVQlIa4nOphP6eonYj+ZBAAdj0=";
    "linux-arm64" = "sha256-/JqT4WtaXpJQ5HK32JgLHsffb4beDgGvzhaI7QGLV7M=";
    "linux-x64" = "sha256-J/aJ2kBMQBW9spWZ9AlZNuTvnP+r+05xU5a6YE0jE8Q=";
  };
}
