{
  stdenv,
  fetchurl,
  lib,
}:

let
  version = "0.1.0";
  tag = "publisher-cli-v${version}";

  platformSuffix =
    if stdenv.hostPlatform.isLinux then
      builtins.replaceStrings [ "gnu" ] [ "musl" ] stdenv.hostPlatform.rust.rustcTarget
    else
      stdenv.hostPlatform.rust.rustcTarget;

  hashes = {
    "aarch64-apple-darwin" = "sha256-g4BPUHNk3Qpbxk39fm/7GAKioELhs4QHYP/Q9SyyLqQ=";
    "x86_64-apple-darwin" = "sha256-sJXOoUPjvs49K1K8GjaBc+co00DGQryM1D6vNSrFULo=";
    "aarch64-unknown-linux-musl" = "sha256-GIWTzbggL7DHhSuxMO+/hgGlGCMdwGEtFq9RX5IZxVQ=";
    "x86_64-unknown-linux-musl" = "sha256-88Rr+ADE3MeCBYdTH9rt2RYoF7wBr7LmNBb+x86+tFM=";
  };
in
stdenv.mkDerivation {
  pname = "solana-kit-publisher";
  inherit version;

  src = fetchurl {
    url = "https://github.com/pina-rs/solana_kit/releases/download/${tag}/solana-kit-publisher-${platformSuffix}-${tag}.tar.gz";
    hash = hashes.${platformSuffix} or lib.fakeHash;
  };

  sourceRoot = ".";
  dontBuild = true;
  dontStrip = stdenv.hostPlatform.isDarwin;

  installPhase = ''
    runHook preInstall
    install -Dm755 solana-kit-publisher "$out/bin/solana-kit-publisher"
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    actualVersion=$("$out/bin/solana-kit-publisher" --version)
    printf '%s\n' "$actualVersion"
    test "$actualVersion" = "solana-kit-publisher ${version}"
    "$out/bin/solana-kit-publisher" --help
    runHook postInstallCheck
  '';

  meta = {
    description = "Publish a Solana dApp Store release through the approved portal";
    homepage = "https://github.com/pina-rs/solana_kit";
    license = lib.licenses.unlicense;
    mainProgram = "solana-kit-publisher";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
  };
}
