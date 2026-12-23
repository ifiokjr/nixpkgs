{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  zlib,
  lib,
}:

let
  version = "0.69.0";

  # Rust target triple for the host platform, e.g. aarch64-apple-darwin.
  platformSuffix = stdenv.hostPlatform.rust.rustcTarget;

  hashes = {
    "aarch64-apple-darwin" = "sha256-iN6K/UD2UoUr9QYmIdXw1xqfK6w/xw5AojcqyWrT6us=";
    "x86_64-apple-darwin" = "sha256-u3P02rgx8IQAX4BxPIlGyvNMEFogPwNdwlt3SRG08Ow=";
    "aarch64-unknown-linux-gnu" = "sha256-2/lUXnpNnA2usOZqwJXD2d1Crriay5dsz5QtQeppJew=";
    "x86_64-unknown-linux-gnu" = "sha256-HhCF6nhMFTAnvAFgs3/FMO++utMXURWPKoBjaE3iPjU=";
  };
in
stdenv.mkDerivation {
  pname = "kani";
  inherit version;

  src = fetchurl {
    url = "https://github.com/model-checking/kani/releases/download/kani-${version}/kani-${version}-${platformSuffix}.tar.gz";
    hash = hashes.${platformSuffix} or lib.fakeHash;
  };

  sourceRoot = "kani-${version}";
  dontBuild = true;
  dontStrip = true;
  dontFixup = stdenv.isDarwin;

  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
  # librustc_driver is provided at runtime by the rust toolchain that kani
  # setup manages (kani-driver sets LD_LIBRARY_PATH when spawning
  # kani-compiler); it is not shipped in the release bundle.
  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.isLinux [ "librustc_driver-*.so" ];
  buildInputs = lib.optionals stdenv.isLinux [
    stdenv.cc.cc.lib
    zlib
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -R ./* $out/

    ln -s $out/bin/kani-driver $out/bin/kani
    ln -s $out/bin/kani-driver $out/bin/cargo-kani

    if [ -d $out/scripts ]; then
      patchShebangs $out/scripts
    fi

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/kani --version
    runHook postInstallCheck
  '';

  meta = with lib; {
    description = "Bit-precise model checker for Rust";
    homepage = "https://model-checking.github.io/kani/";
    license = [
      licenses.asl20
      licenses.mit
    ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    maintainers = [ ];
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
    mainProgram = "kani";
    tags = [
      "cli"
      "rust"
      "verification"
      "model-checking"
    ];
  };
}
