{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.5.29";

  platformKey =
    {
      "aarch64-darwin" = "darwin_arm64";
      "x86_64-linux" = "linux_amd64_musl";
      "aarch64-linux" = "linux_arm64_musl";
    }
    .${stdenv.hostPlatform.system}
      or (throw "antigravity-cli: unsupported platform ${stdenv.hostPlatform.system}");

  assets = {
    "darwin_arm64" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.29-4984632496750592/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-Ji8uqt2Xq/J9J6MTJAyDoFF56hkEyFq5RU2MDaE+xP9dxA19Hgzn6hWIBcjBxcasV7VzYRmdEfTs5hiyPaWQtQ==";
    };
    "linux_amd64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.29-4984632496750592/linux-x64-musl/cli_linux_x64_musl.tar.gz";
      hash = "sha512-lAPoD3kLg/2QVRZa0PnyFxqZPMtz0h+vLelqLYl1ao17a3mZ3x08go2kgH8fXEY+1RZi2Z36m4kK/U6ApfTLSg==";
    };
    "linux_arm64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.29-4984632496750592/linux-arm-musl/cli_linux_arm64_musl.tar.gz";
      hash = "sha512-2OWFAI2SB5raWvii1qGfOixYRVIy/5QsjwhbuArc1RJPbpQUzAnXJny817XUKrX4Y7eZ+sGYW63p2gv0c/lqYg==";
    };
  };
in
stdenv.mkDerivation {
  pname = "antigravity-cli";
  inherit version;

  src = fetchurl (assets.${platformKey});

  dontBuild = true;
  dontStrip = true;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp antigravity $out/bin/agy
    chmod +x $out/bin/agy

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    HOME=$TMPDIR $out/bin/agy --version | grep -F "${version}"
    runHook postInstallCheck
  '';

  meta = {
    description = "Google Antigravity CLI (agy) - AI coding assistant for the terminal";
    homepage = "https://antigravity.google/docs/cli/reference";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-linux"
    ];
    maintainers = [ ];
    mainProgram = "agy";
    tags = [
      "cli"
      "dev-tool"
      "ai"
    ];
  };
}
