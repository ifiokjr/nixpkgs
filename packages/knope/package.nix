{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.24.1";

  # Upstream Linux binaries are statically linked against musl; the Rust
  # target triple is standard everywhere else.
  platformSuffix =
    if stdenv.hostPlatform.isLinux then
      builtins.replaceStrings [ "gnu" ] [ "musl" ] stdenv.hostPlatform.rust.rustcTarget
    else
      stdenv.hostPlatform.rust.rustcTarget;

  hashes = {
    "aarch64-apple-darwin" = "sha256-A5rxPqHarpOqYiFZuWu73E+8ubFpWO8+7oZHDCrSKTU=";
    "x86_64-apple-darwin" = "sha256-976fMDhIPQvgww67HpDSlVkf4TgnPxu2yplR69ba5CE=";
    "aarch64-unknown-linux-musl" = "sha256-Qi8wJCMoijK8dbhN873WvXr4tTh/TqMgOYb0Nl28FE0=";
    "x86_64-unknown-linux-musl" = "sha256-6Y4CL5UoQIqYAotFTNxGvHJ7MZe2w8DHHmR8Lxc0msc=";
  };
in
stdenv.mkDerivation {
  pname = "knope";
  inherit version;

  src = fetchurl {
    url = "https://github.com/knope-dev/knope/releases/download/knope/v${version}/knope-${platformSuffix}.tgz";
    hash = hashes.${platformSuffix} or lib.fakeHash;
  };

  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp -R ./* $out/bin/
    chmod +x $out/bin/knope

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/knope --version
    runHook postInstallCheck
  '';

  meta = {
    description = "A command line tool for automating common development tasks";
    homepage = "https://knope.tech";
    license = lib.licenses.mit;
    mainProgram = "knope";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "cli"
      "dev-tool"
    ];
  };
}
