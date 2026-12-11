{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.1.3";
  tag = "v${version}";
  system = stdenv.hostPlatform.system;
  assets = {
    "aarch64-darwin" = "aarch64-apple-darwin";
    "aarch64-linux" = "aarch64-unknown-linux-musl";
    "x86_64-linux" = "x86_64-unknown-linux-musl";
  };
  hashes = {
    "aarch64-apple-darwin" = "sha256-7/FDWK0KBDALWTR8Xt+cHMOqPWMtri/JwZsEwTWnK5I=";
    "aarch64-unknown-linux-musl" = "sha256-+/o8MHHW26dmBgxzLHj7G6e2DFAHFlbpT9xn+FIGLUU=";
    "x86_64-unknown-linux-musl" = "sha256-jSUwen+Z41/ksYhDMWY7onYHjOqjLoArmzZI1zX/ZoQ=";
  };
  target = assets.${system} or (throw "leptos-aria: unsupported system ${system}");
in
stdenv.mkDerivation {
  pname = "leptos-aria";
  inherit version;

  src = fetchurl {
    url = "https://github.com/ifiokjr/leptos_aria/releases/download/${tag}/leptos-aria-${target}-${tag}.tar.gz";
    hash = hashes.${target};
  };

  sourceRoot = ".";
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 leptos-aria "$out/bin/leptos-aria"

    runHook postInstall
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    actualVersion=$("$out/bin/leptos-aria" --version)
    printf '%s\n' "$actualVersion"
    test "$actualVersion" = "leptos-aria ${version}"

    runHook postInstallCheck
  '';

  meta = {
    description = "Headless, accessible Leptos components ported from React Aria";
    homepage = "https://github.com/ifiokjr/leptos_aria";
    license = lib.licenses.unlicense;
    mainProgram = "leptos-aria";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
  };
}
