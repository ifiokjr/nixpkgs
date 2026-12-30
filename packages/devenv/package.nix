{
  lib,
  stdenv,
  fetchurl,
  makeBinaryWrapper,
  cachix,
  nixd,
  glibcLocalesUtf8 ? null,
}:

let
  version = "2.5.0";

  # Rust-style target triple for the host platform, e.g. aarch64-apple-darwin:
  # the build-devenv-prebuilt workflow names its release archives this way.
  platformSuffix = stdenv.hostPlatform.rust.rustcTarget;

  # Upstream publishes no release tarballs on GitHub releases. These archives
  # are built once per version by .github/workflows/build-devenv-prebuilt.yml
  # from upstream's `devenv-static-unwrapped` flake output (using
  # devenv.cachix.org when cached) and attached to this repo's
  # `prebuilt/devenv/<version>` release.
  hashes = {
    "aarch64-apple-darwin" = lib.fakeHash;
    "aarch64-unknown-linux-gnu" = lib.fakeHash;
    "x86_64-unknown-linux-gnu" = lib.fakeHash;
  };
in
stdenv.mkDerivation {
  pname = "devenv";
  inherit version;

  src = fetchurl {
    url = "https://github.com/ifiokjr/nixpkgs/releases/download/prebuilt/devenv/${version}/devenv-${platformSuffix}.tar.gz";
    hash = hashes.${platformSuffix} or (throw "devenv: no prebuilt for ${platformSuffix}");
  };

  sourceRoot = ".";

  nativeBuildInputs = [ makeBinaryWrapper ];

  dontBuild = true;
  # The upstream release profile already strips symbols, and stripping on
  # macOS invalidates the ad-hoc signature on Apple Silicon.
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 devenv $out/bin/devenv
    if [ -f secretspec ]; then
      install -Dm755 secretspec $out/bin/secretspec
    fi
    if [ -f LICENSE ]; then
      install -Dm644 LICENSE $out/share/licenses/devenv/LICENSE
    fi

    wrapProgram $out/bin/devenv \
      --prefix PATH ":" "$out/bin:${lib.getBin cachix}/bin:${lib.getBin nixd}/bin" \
      ${lib.optionalString (stdenv.hostPlatform.isLinux && glibcLocalesUtf8 != null) ''
        --set-default LOCALE_ARCHIVE ${glibcLocalesUtf8}/lib/locale/locale-archive
      ''}

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    $out/bin/devenv --version

    runHook postInstallCheck
  '';

  meta = {
    description = "Fast, Declarative, Reproducible, and Composable Developer Environments";
    homepage = "https://devenv.sh/";
    license = lib.licenses.asl20;
    mainProgram = "devenv";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "cli"
      "dev-tool"
      "nix"
    ];
  };
}
