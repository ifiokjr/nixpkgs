{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.6.0";
  tag = "v${version}";
  system = stdenv.hostPlatform.system;

  # Upstream names assets by OS and architecture, with musl static builds for
  # Linux. It also publishes x86_64-darwin and Windows archives, which this
  # flake does not expose.
  asset =
    {
      "aarch64-darwin" = "macos-aarch64";
      "x86_64-linux" = "linux-x86_64-musl";
      "aarch64-linux" = "linux-aarch64-musl";
    }
    .${system} or (throw "sculta: unsupported system ${system}");

  hashes = {
    "aarch64-darwin" = "sha256-EZMdxoNIf9SklJdbI8TWO0TdW1CrKFdm0zNShSWksUg=";
    "x86_64-linux" = "sha256-YCMPIN/G8UdKRQhNZSmqly0/ma10144TRG5c4Pn6c0U=";
    "aarch64-linux" = "sha256-LtvTFsemtwi1rCzVDLBrOfChGWZdPFh/q8LXef2rns8=";
  };
in
stdenv.mkDerivation {
  pname = "sculta";
  inherit version;

  src = fetchurl {
    url = "https://github.com/wrong-nebula/sculta/releases/download/${tag}/sculta-${asset}.tar.gz";
    hash = hashes.${system} or lib.fakeHash;
  };

  dontBuild = true;
  # The Darwin release binaries are signed; stripping them invalidates the
  # signature on Apple Silicon.
  dontStrip = stdenv.hostPlatform.isDarwin;

  sourceRoot = ".";

  # The archive ships the CLI and its MCP server side by side.
  installPhase = ''
    runHook preInstall

    install -Dm755 sculta $out/bin/sculta
    install -Dm755 sculta-mcp $out/bin/sculta-mcp

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/sculta --version
    runHook postInstallCheck
  '';

  meta = {
    description = "Pure-Rust 3D modeling engine for AI agents with a CLI and MCP server";
    homepage = "https://github.com/wrong-nebula/sculta";
    license = lib.licenses.mit;
    mainProgram = "sculta";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "3d"
      "ai"
      "cli"
      "graphics"
    ];
  };
}
