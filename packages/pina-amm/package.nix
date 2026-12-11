{
  lib,
  fetchFromGitHub,
  pkg-config,
  rustPlatform,
  zstd,
}:

let
  version = "0.3.0";
in
rustPlatform.buildRustPackage {
  pname = "pina-amm";
  inherit version;

  src = fetchFromGitHub {
    owner = "pina-rs";
    repo = "amm";
    rev = "v${version}";
    hash = "sha256-bKL+6JLuZfLhVEHBWGYFUlG1lXW9TuIUIneCHLSV62c=";
  };

  cargoHash = "sha256-GbwplcvKmbJtkQtPvAZl2JuzJVkQnu4uLeTaSUbnrvo=";
  buildAndTestSubdir = "crates/pina_amm_cli";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zstd ];

  doCheck = false;
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    actualVersion=$("$out/bin/pina-amm" --version)
    printf '%s\n' "$actualVersion"
    test "$actualVersion" = "pina-amm ${version}"
    "$out/bin/pina-amm" --help

    runHook postInstallCheck
  '';

  meta = {
    description = "Command-line interface for the Pina AMM on Solana";
    homepage = "https://github.com/pina-rs/amm";
    license = lib.licenses.asl20;
    mainProgram = "pina-amm";
    sourceProvenance = [ lib.sourceTypes.fromSource ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
  };
}
