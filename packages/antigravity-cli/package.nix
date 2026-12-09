{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.5.27";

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
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-Oms7UMJ9KXdDlRiBi/7bGPdt9ySL57Cp/oz9wv1w4f3XYb4f/wjvWDEfm5BISugM8WnQCkkl7L3YMHh1Qjsf8g==";
    };
    "linux_amd64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/linux-x64-musl/cli_linux_x64_musl.tar.gz";
      hash = "sha512-Y28axAUOoaO2wyL6dLdYgFw1Mj5cF9ZSggkW0cHiSZJf6g9ahKQ6I422zwtaURRGLWkl7XKBpgFQjPsXA9Ew+w==";
    };
    "linux_arm64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/linux-arm-musl/cli_linux_arm64_musl.tar.gz";
      hash = "sha512-9etYHYHOuyR8elrvuNbNsdt1yy5aRKpDhpdIah35XpGXFtzNaBl4y/8+z25AFlHD3s0lh83dzhCQIH9gnR5mqw==";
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
