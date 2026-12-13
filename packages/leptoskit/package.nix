{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.5.0";
  tag = "v${version}";
  system = stdenv.hostPlatform.system;
  assets = {
    "aarch64-darwin" = "aarch64-apple-darwin";
    "aarch64-linux" = "aarch64-unknown-linux-musl";
    "x86_64-linux" = "x86_64-unknown-linux-musl";
  };
  hashes = {
    "aarch64-apple-darwin" = "sha256-xilZRu7SFg/Lf90No6QHSxOMsAkiX0xsRL1sF/Pv8Vw=";
    "aarch64-unknown-linux-musl" = "sha256-l24YQEAVQSimU7oTpqQZgmw6rz6oz6i4X8dXEEapWH0=";
    "x86_64-unknown-linux-musl" = "sha256-35RGaq4dFSzO/ul6/yheV39IKY5RRaUx1djTtCa+s6s=";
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

    # Upstream ships two builds that differ only in the embedded command name.
    # The symlink avoids installing a second ~69 MiB binary.
    install -Dm755 lk "$out/bin/lk"
    ln -s lk "$out/bin/leptoskit"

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
