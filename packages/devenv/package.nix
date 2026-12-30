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
  # from upstream's `devenv-static` flake output (using devenv.cachix.org when
  # cached) and attached to this repo's `prebuilt/devenv/<version>` release.
  hashes = {
    "aarch64-apple-darwin" = "sha256-9NOgRNS0dGfxtWtaOtMXce80/cPY6ieWYmU89pExbPQ=";
    "aarch64-unknown-linux-gnu" = "sha256-xljAuVI30HZHLwhIm6XqluQr0d69iz0a/uEJlc1moFI=";
    "x86_64-unknown-linux-gnu" = "sha256-EQkKZ8/4beJVNWCRViM8bkbhiCuRWhlfumtCKHzkDdM=";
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

  installPhase =
    let
      setDefaultLocaleArchive = lib.optionalString (
        stdenv.hostPlatform.isLinux && glibcLocalesUtf8 != null
      ) "--set-default LOCALE_ARCHIVE ${glibcLocalesUtf8}/lib/locale/locale-archive";
    in
    ''
      runHook preInstall

      install -Dm755 bin/devenv $out/bin/devenv
      install -Dm755 bin/devenv-run-tests $out/bin/devenv-run-tests
      install -Dm755 bin/devenv-proxy $out/bin/devenv-proxy
      install -Dm755 bin/secretspec $out/bin/secretspec

      for subdir in man bash-completion fish/vendor_completions.d zsh/site-functions; do
        if [ -d "share/$subdir" ]; then
          mkdir -p "$out/share/$subdir"
          cp -R "share/$subdir/." "$out/share/$subdir/"
        fi
      done

      if [ -f LICENSE ]; then
        install -Dm644 LICENSE $out/share/licenses/devenv/LICENSE
      fi

      wrapProgram $out/bin/devenv \
        --prefix PATH ":" "$out/bin:${lib.getBin cachix}/bin:${lib.getBin nixd}/bin" \
        ${setDefaultLocaleArchive}

      wrapProgram $out/bin/devenv-run-tests \
        --prefix PATH ":" "$out/bin:${lib.getBin cachix}/bin:${lib.getBin nixd}/bin" \
        ${setDefaultLocaleArchive}

      # Make devenv hook load automatically on fish.
      mkdir -p $out/share/fish/vendor_conf.d
      echo "$out/bin/devenv hook fish | source" > $out/share/fish/vendor_conf.d/devenv.fish

      # Make devenv hook load automatically on nushell. Unlike fish's
      # `source`, Nu needs a static file.
      mkdir -p $out/share/nushell/vendor/autoload
      $out/bin/devenv hook nu > $out/share/nushell/vendor/autoload/devenv.nu

      runHook postInstall
    '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    version_out=$($out/bin/devenv --version)
    echo "$version_out"
    [[ "$version_out" == *"${version}"* ]]

    test_version_out=$($out/bin/devenv-run-tests --version)
    echo "$test_version_out"
    [[ "$test_version_out" == *"${version}"* ]]

    $out/bin/devenv-proxy --help > /dev/null
    $out/bin/secretspec --help > /dev/null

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
