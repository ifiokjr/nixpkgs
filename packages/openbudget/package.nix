{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "1.4.0";
  tag = "v${version}";

  # Upstream Linux binaries are statically linked against musl; the Rust
  # target triple is standard everywhere else.
  target =
    {
      "aarch64-darwin" = "aarch64-apple-darwin";
      "x86_64-darwin" = "x86_64-apple-darwin";
      "aarch64-linux" = "aarch64-unknown-linux-musl";
      "x86_64-linux" = "x86_64-unknown-linux-musl";
    }
    .${stdenv.hostPlatform.system}
      or (throw "openbudget: unsupported system ${stdenv.hostPlatform.system}");

  hashes = {
    "aarch64-apple-darwin" = "sha256-9RetOqUegjUjBttxJN3HSpIGV+m4b+P3yk07azwJQRo=";
    "x86_64-apple-darwin" = "sha256-ox3KX6wG1xwzoqcp2rNiXx6i9i6TWvhqOR2W88ppNBc=";
    "aarch64-unknown-linux-musl" = "sha256-1CSsD2DKlWZK8VSKvzmHKUYwuK2wxwGMdPkpVy27KdQ=";
    "x86_64-unknown-linux-musl" = "sha256-jin5KoSrSQMUC3Fl7FeeADhW6kf3z7mjOxPKdu0k6Uk=";
  };
in
stdenv.mkDerivation {
  pname = "openbudget";
  inherit version;

  src = fetchurl {
    url = "https://github.com/openbudgetfun/openbudget/releases/download/${tag}/openbudget-${target}-${tag}.tar.gz";
    hash = hashes.${target};
  };

  sourceRoot = ".";

  dontConfigure = true;
  dontBuild = true;
  # The macOS binaries are signed and notarized, and the Linux ones are static
  # and already stripped. Ship both exactly as released.
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 openbudget $out/bin/openbudget
    runHook postInstall
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    actualVersion=$($out/bin/openbudget --version)
    echo "$actualVersion"
    test "$actualVersion" = "openbudget ${version}"
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''

    # Signed by KickJump Limited. A sandboxed build cannot start codesign
    # (exit 126 or 127), which says nothing about the signature.
    status=0
    /usr/bin/codesign --verify --strict --verbose=2 \
      -R '=anchor apple generic and certificate leaf[subject.OU] = "3DM9TGDHP3"' \
      $out/bin/openbudget || status=$?
    case $status in
      0) echo "codesign: signature is valid" ;;
      126 | 127) echo "codesign: not available in this sandbox, signature not checked" ;;
      *) exit "$status" ;;
    esac
  ''
  + ''

    runHook postInstallCheck
  '';

  meta = {
    description = "Your budget from the terminal, and in the AI app you already use";
    homepage = "https://openbudget.fun";
    changelog = "https://github.com/openbudgetfun/openbudget/releases/tag/${tag}";
    license = lib.licenses.asl20;
    mainProgram = "openbudget";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
      "x86_64-darwin"
    ];
    tags = [
      "cli"
      "finance"
    ];
  };
}
