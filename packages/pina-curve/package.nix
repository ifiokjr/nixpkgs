{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  rustPlatform,
  zstd,
}:

let
  version = "0.3.0";
in
rustPlatform.buildRustPackage {
  pname = "pina-curve";
  inherit version;

  src = fetchFromGitHub {
    owner = "pina-rs";
    repo = "bonding_curve";
    rev = "v${version}";
    hash = "sha256-jctJJojOkEb1qvlqJDTAZVZg6Yt5GYjW21+ccf41lrU=";
  };

  cargoHash = "sha256-eg8hDwDSB5sSDrJm7g23Xvvm5YfllfUXKEjAG/Mxxf8=";
  buildAndTestSubdir = "crates/pina_bonding_curve_cli";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zstd ];

  doCheck = false;

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    actualVersion=$("$out/bin/pina-curve" --version)
    printf '%s\n' "$actualVersion"
    test "$actualVersion" = "pina-curve ${version}"
    "$out/bin/pina-curve" --help

    runHook postInstallCheck
  '';

  meta = {
    description = "Command-line interface for the Pina Bonding Curve on Solana";
    homepage = "https://github.com/pina-rs/bonding_curve";
    license = lib.licenses.asl20;
    mainProgram = "pina-curve";
    sourceProvenance = [ lib.sourceTypes.fromSource ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
  };
}
