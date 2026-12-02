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
  # Pre-release 5.0 track (v5.0.0-alpha.1). Only addressable via `agave-5_0`,
  # `agave-5`, or `agave_5` — `agave` and `solana` stay on the 4.x line.
  #
  # Like 4.5, 5.0 does not ship an x86_64-apple-darwin tarball or
  # cargo-build-sbf (install cargo-build-sbf from anza-xyz/cargo-build-sbf),
  # so this track omits Intel macOS and does not bundle platform-tools.
  # Fetched from upstream until `update.yml` publishes the attested
  # `mirror/agave/v5.0.0-alpha.1` release.
  version = "5.0.0-alpha.1";

  hashes = {
    "aarch64-apple-darwin" = "sha256-lg4JXrE+8DNFv2ZN4v3cNkj6a8lHuiyp/jxzGTIwKrE=";
    "x86_64-unknown-linux-gnu" = "sha256-A8+a8jmXy0FAYjXoWQhi6UGCtTY4z7/Y5QZM8Dgfdus=";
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
  pname = "agave-5_0";
}
