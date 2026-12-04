{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.5.24";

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
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/darwin-arm/cli_mac_arm64.tar.gz";
      hash = "sha512-XLF/1ZMuaG1xW4frSluQHY0jozUKrXMhD04eyO/c6QWKDSQBCEWY7s/qa9B0sO+sLFrodKVuo1UtSvlgkRl+KA==";
    };
    "linux_amd64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/linux-x64-musl/cli_linux_x64_musl.tar.gz";
      hash = "sha512-2egr4rOW6ThXHwKkS8JGtroKx4oe2C7pL/nfEDqbCVL4W/Onshz6mFltfKeYEMZQjpLD/1JkZOJdLfkhdZZezQ==";
    };
    "linux_arm64_musl" = {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/linux-arm-musl/cli_linux_arm64_musl.tar.gz";
      hash = "sha512-xnuhtHyInXZhFulURujQY+pXVw0tw8EMFXEWuj4wb++5Oa4Jxo7+Yvk/1VzVD2GyMwZgfOqnMm5D0uYXF2eRJA==";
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
