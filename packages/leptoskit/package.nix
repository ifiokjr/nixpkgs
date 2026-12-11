{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.4.0";
  tag = "v${version}";
  system = stdenv.hostPlatform.system;
  assets = {
    "aarch64-darwin" = "aarch64-apple-darwin";
    "aarch64-linux" = "aarch64-unknown-linux-musl";
    "x86_64-linux" = "x86_64-unknown-linux-musl";
  };
  hashes = {
    "aarch64-apple-darwin" = "sha256-XY8N/HZrftDte1h/uidTk/xLYGkBwrE98n/oBBizmPw=";
    "aarch64-unknown-linux-musl" = "sha256-7olqelrAS1m0Dj1/jDswRl5l98toUKKf0E5cMaHhTsA=";
    "x86_64-unknown-linux-musl" = "sha256-ZESj6ebMTBpDKuvwNJ8iU8j+W5NZy708sl/uMxfwLmE=";
  };
  target = assets.${system} or (throw "leptoskit: unsupported system ${system}");
in
stdenv.mkDerivation {
  pname = "leptoskit";
  inherit version;

  src = fetchurl {
    url = "https://github.com/leptoskit/leptoskit/releases/download/${tag}/leptoskit-${target}-${tag}.tar.gz";
    hash = hashes.${target};
  };

  sourceRoot = ".";
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 lk "$out/bin/lk"
    install -Dm755 leptoskit "$out/bin/leptoskit"

    runHook postInstall
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    for binary in lk leptoskit; do
      actualVersion=$("$out/bin/$binary" --version)
      printf '%s: %s\n' "$binary" "$actualVersion"
      test "$actualVersion" = "leptoskit ${version}"
    done

    runHook postInstallCheck
  '';

  meta = {
    description = "Rust toolkit for building Leptos apps that run on the web and as native widgets";
    homepage = "https://github.com/leptoskit/leptoskit";
    license = lib.licenses.unlicense;
    mainProgram = "lk";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
  };
}
