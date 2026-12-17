{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  dbus,
}:

let
  version = "0.5.5";

  # Rust target triple for the host platform, e.g. aarch64-apple-darwin.
  platformSuffix = stdenv.hostPlatform.rust.rustcTarget;

  # Official release binaries, built from stable Rust and attested by the
  # upstream publish workflow (RUSTSEC-2026-0620 mitigation).
  hashes = {
    "aarch64-apple-darwin" = "sha256-5ma2vjueoOLH2TvbeYvAKHEZwndJqoupaehmujIjvP8=";
    "aarch64-unknown-linux-gnu" = "sha256-yfp6lNsMkdAxZPW8ul6iiPxcp9uXNpjUHOy4ZjFVA+c=";
    "x86_64-unknown-linux-gnu" = "sha256-Q8R0Vkas5+hXbRfxYu2304q1KjWVoRJU73cZJZkmjos=";
  };
in
stdenv.mkDerivation {
  pname = "monosecret";
  inherit version;

  src = fetchurl {
    url = "https://github.com/ifiokjr/monosecret/releases/download/v${version}/monosecret-${platformSuffix}-v${version}.tar.gz";
    hash = hashes.${platformSuffix} or (throw "monosecret: no prebuilt for ${platformSuffix}");
  };

  dontUnpack = true;
  dontBuild = true;
  dontStrip = true;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    stdenv.cc.cc.lib
    # The keyring crate talks to the system secret service over dbus.
    dbus
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    tar xzf $src -C $out/bin/
    chmod +x $out/bin/monosecret

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    echo "Checking monosecret version..."
    $out/bin/monosecret --version

    runHook postInstallCheck
  '';

  meta = {
    description = "Declarative secrets, every environment, any provider";
    homepage = "https://ifiokjr.github.io/monosecret";
    license = lib.licenses.asl20;
    mainProgram = "monosecret";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "cli"
      "dev-tool"
      "rust"
      "secrets"
    ];
  };
}
