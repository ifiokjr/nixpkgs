{
  stdenv,
  fetchurl,
  lib,
  undmg,
  makeWrapper,
  patchelf,
}:

let
  version = "1.33.0-pre";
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
    "aarch64-darwin" = "sha256-J8cZ0FnFlhOmLNuXBgyWwjjYUF2RAnOkwi1hztwuZ7Y=";
    "x86_64-darwin" = "sha256-q7P91F6GUNhGwa8NbgYr77K6QdUKRkmv46WyZKFtr0Y=";
    "aarch64-linux" = "sha256-10mbiLDKxT5t9ESwosN9G8WEPzE5Og28JfBFK45tN6s=";
    "x86_64-linux" = "sha256-uWZk2Ysi4okg2G0AYXqYmDUcU6bipzyXwz0/3CT2wIc=";
  };
}
