{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  cargo,
  rustc,
  rustup,
  lib,
  zlib,
  openssl,
  udev,
}:

let
  # Newest Agave release Anza has published on the 4.5 line. There is no
  # stable 4.5.0 ("recommended for general adoption") yet. v4.5.0-rc.1 is a
  # published GitHub release with the prerelease flag unset; the release notes
  # call it a mainnet-beta upgrade candidate for 20% adoption.
  #
  # 4.5 stops shipping two things every older track in this repo pins:
  # the x86_64-apple-darwin release tarball, and cargo-build-sbf (it now
  # lives in anza-xyz/cargo-build-sbf). This track therefore has no Intel
  # macOS hash and does not bundle platform-tools. It is fetched from
  # upstream rather than mirror/agave: mirror.json still requires the Intel
  # macOS tarball, so that mirror tag does not exist for this version.
  version = "4.5.0-rc.1";

  hashes = {
    "aarch64-apple-darwin" = "sha256-kuq4JuxYCoyRs5MV4X/ezOW9YC0sD7VGe43KLwBYYEA=";
    "x86_64-unknown-linux-gnu" = "sha256-ZPovXh331ugArhqGAuj6X83+LNMcULCoDY4mW+j/9yQ=";
  };
in
import ../agave/common.nix {
  inherit
    stdenv
    fetchurl
    autoPatchelfHook
    makeWrapper
    cargo
    rustc
    rustup
    lib
    zlib
    openssl
    udev
    version
    hashes
    ;
  pname = "agave-4_5";
}
