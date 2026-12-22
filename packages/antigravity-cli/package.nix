{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.6.2";

  platformKey =
    {
      "aarch64-darwin" = "darwin_arm64";
      "x86_64-linux" = "linux_amd64";
      "aarch64-linux" = "linux_arm64";
    }
    .${stdenv.hostPlatform.system}
      or (throw "antigravity-cli: unsupported platform ${stdenv.hostPlatform.system}");

  assets = {
    "darwin_arm64" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.2-5702762789470208/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-Os1DgZkEk66TgLeHDnZgLIXSir4AxjNbOwm+Gq8S3L63hM7d6k0q08mPKks8fu/M8OiAySNaWu7HuJq2Q2MOwA==";
    };
    "linux_amd64" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.2-5702762789470208/linux-x64/cli_linux_x64.tar.gz";
      hash = "sha512-l85taWwE+MyHGpIJfAQ+D50JIpiWOn7Cr42bX3LYPcK2LrsGf78quNTQa7q7kUCFBNv9JPk/VX/TnUAIjNrpcQ==";
    };
    "linux_arm64" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.2-5702762789470208/linux-arm/cli_linux_arm64.tar.gz";
      hash = "sha512-XFvfkBX7XfMnJuTnnYf/GXOSiBNSgZWPjHkpHisUQhKDpFTDkzYAzBHcDkvJBbxiED0J31tTBGYEr+qWijXQXQ==";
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
