{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.6.0";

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
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.0-6289397793030144/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-JsZGfMs1+X2LI7Qv1Koq/mXZ36kIEmv7e44+9fWyDtTBm6pHGpwHjI6pz09oC5H6WqYUFLgl3L6B6VUFSz5qTQ==";
    };
    "linux_amd64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.0-6289397793030144/linux-x64-musl/cli_linux_x64_musl.tar.gz";
      hash = "sha512-TSSkH6O62NudMDlp2yAE1r1byTknR8J9j+c58Ej8Wf+t5MZquXroSBSwfejWbr0c+XoHseCEZVUy2iSHrmw/vA==";
    };
    "linux_arm64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.0-6289397793030144/linux-arm-musl/cli_linux_arm64_musl.tar.gz";
      hash = "sha512-t2WCfpuMV9UFBJWcacJj25ThG6oPe+CMTO+CNSKiOKLiA94DEw18+1OjH0dWw820XQ10QM/NuDObu/9phBLgKQ==";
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
