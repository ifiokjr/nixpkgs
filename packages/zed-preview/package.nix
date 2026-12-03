{
  stdenv,
  fetchurl,
  lib,
  undmg,
  makeWrapper,
  patchelf,
}:

let
  version = "1.32.0-pre";
in
import ../zed/package.nix {
  inherit
    stdenv
    fetchurl
    lib
    undmg
    makeWrapper
    patchelf
    ;
  channel = "preview";
  overrideVersion = version;
  zedHashes = {
    "aarch64-darwin" = "sha256-Dn1UAYRcY7705GutnjSyB8h86i3HPNCv5wxvpNkmXr4=";
    "x86_64-darwin" = "sha256-3uCF8pYoNudkXs9OEJQcP2kOf1r4uaDCnfaPV3DiexU=";
    "aarch64-linux" = "sha256-O++dD7dDpn1Ps5a1hTXuifuQn0lbaUB6NB7pwY28xko=";
    "x86_64-linux" = "sha256-ZEo21n3Tsr7FDFx+X7Vnw1exqB+R7Fr6aZx/9SQyBGQ=";
  };
}
