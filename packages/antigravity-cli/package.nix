{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.5.31";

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
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.31-6688508300099584/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-ICAHXNmJFbZOnb6yNErXdOaxEZtWhHO0kulMeUPyUk2A0vmzH2hbHBqE5V2JyGSNnvjcayUiG9Pjlot7Afznaw==";
    };
    "linux_amd64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.31-6688508300099584/linux-x64-musl/cli_linux_x64_musl.tar.gz";
      hash = "sha512-EaDOEz6qd+z+OStWmiXuof2ibypGjZdfRm3dsWuUPFaZ1SJoGRMQbSs283WvWcw8KHgZY4UiSpII4d1g4bWg9g==";
    };
    "linux_arm64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.31-6688508300099584/linux-arm-musl/cli_linux_arm64_musl.tar.gz";
      hash = "sha512-e+iL5jTpv6MBicVmDHHvLw5bJDksRGiulrg9uzMYgLebaMev7hkMdPiRp0htUrItpc6o2d1xJG8w9uwCac2wDg==";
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
