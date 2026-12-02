{
  lib,
  stdenv,
  fetchurl,
  unzip,
}:

let
  version = "0.1.14-nightly.20261201.5580";

  # Upstream publishes the desktop app as a zipped bundle per architecture; the
  # CLI lives in `t3code-nightly` and both tracks release together.
  assetSuffix =
    {
      "aarch64-darwin" = "arm64";
      "x86_64-darwin" = "x64";
    }
    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");

  archive = "T3-Code-${version}-${assetSuffix}.zip";
in
stdenv.mkDerivation {
  pname = "t3code-app-nightly";
  inherit version;

  src = fetchurl {
    url = "https://github.com/pingdotgg/t3code/releases/download/v${version}/${archive}";
    hash = "sha256-jWFbiUyll53GE4D7V64cuwWDs+FOxvqxrQUJIcEzO1I=";
  };

  nativeBuildInputs = [ unzip ];

  dontConfigure = true;
  dontBuild = true;
  # Electron's bundle is code-signed; stripping or rewriting it invalidates the
  # signature and macOS then refuses to launch the app.
  dontStrip = true;
  dontPatchShebangs = true;

  unpackPhase = ''
    runHook preUnpack
    unzip -q "$src"
    runHook postUnpack
  '';

  # nix-darwin links every `$out/Applications/*.app` into /Applications, so the
  # bundle keeps its normal on-disk name.
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/Applications"
    cp -R "T3 Code (Nightly).app" "$out/Applications/"
    runHook postInstall
  '';

  meta = {
    description = "T3 Code desktop app (nightly channel)";
    homepage = "https://t3.codes";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "aarch64-darwin"
      "x86_64-darwin"
    ];
  };
}
