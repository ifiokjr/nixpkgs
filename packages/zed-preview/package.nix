{
  stdenv,
  fetchurl,
  lib,
  undmg,
  makeWrapper,
  patchelf,
}:

let
  version = "1.34.0-pre";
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
    "aarch64-darwin" = "sha256-Hr3FJ7v8z12KfVI9/XXHYpdy72DBl/nW3NaV1iq5Ofc=";
    "x86_64-darwin" = "sha256-KPJupkF7TWumYolu3PXF1FwrARibueOmOWN/8zl0U+g=";
    "aarch64-linux" = "sha256-TSKqU+J9siq7GkhsAXtBZtY9RTIGocG6crkwX8URo0s=";
    "x86_64-linux" = "sha256-BkcbNumfNeS9jYT3OwWwjx7KoLKlpJsV3URW0PdcjOw=";
  };
}
