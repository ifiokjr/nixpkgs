{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.1.16-nightly.20261210.5992";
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
    "darwin-arm64" = "sha256-V/94fdzkrx9UEg0TpPRWLFW7RE7wPQRkrHbJ9zj0alU=";
    "linux-arm64" = "sha256-ZjEXhTnk6S690qLPCW1ZYIJ3ATgKO5C9YbM7YAoUtjI=";
    "linux-x64" = "sha256-+N7CqILriAfjTMIovRIrbmssOJPWuk1ricrAUDqPEgA=";
  };
}
