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
    "aarch64-linux" = "aarch64-unknown-linux-musl";
    "x86_64-linux" = "x86_64-unknown-linux-musl";
  };
  hashes = {
    "aarch64-unknown-linux-musl" = "sha256-1344gXJgPEogKBZg+opeJl8bAL8etU0toslk9BP/uew=";
    "x86_64-unknown-linux-musl" = "sha256-Y0I/JZY1TNAG/7CX7uUX4vAkIxfagcsuhR5uGrXxP7E=";
  };
  target = assets.${system} or (throw "simbox: unsupported system ${system}");
  release = "simbox-${tag}-${target}";
in
stdenv.mkDerivation {
  pname = "simbox";
  inherit version;

  src = fetchurl {
    url = "https://github.com/leptoskit/simbox/releases/download/${tag}/${release}.tar.gz";
    hash = hashes.${target};
  };

  sourceRoot = release;
  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 simbox "$out/bin/simbox"
    install -Dm644 -t "$out/share/licenses/simbox" LICENSE-MIT LICENSE-UNLICENSE

    cp -R THIRD-PARTY-NOTICES/ "$out/share/licenses/simbox/"

    runHook postInstall
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    help=$("$out/bin/simbox" --help)
    versionLine="''${help%%$'\n'*}"
    printf '%s\n' "$versionLine"
    test "$versionLine" = "simbox ${version}"

    runHook postInstallCheck
  '';

  meta = {
    description = "Independent Rust runtime for executing simulator workloads natively on Linux";
    homepage = "https://github.com/leptoskit/simbox";
    license = with lib.licenses; [
      mit
      unlicense
    ];
    mainProgram = "simbox";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
  };
}
