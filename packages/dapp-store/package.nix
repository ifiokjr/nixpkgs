{
  lib,
  buildDartApplication,
  fetchurl,
}:

buildDartApplication (finalAttrs: {
  pname = "dapp-store";
  version = "0.4.2";

  src = fetchurl {
    url = "https://pub.dev/api/archives/solana_kit_dapp_publisher_cli-${finalAttrs.version}.tar.gz";
    hash = "sha256-7y3z4DI6uIWOM5Fo+rNHcRIJfqIkn6uw/nR3mDH5cFM=";
  };

  sourceRoot = ".";

  postPatch = ''
    sed -i '/^resolution: workspace$/d' pubspec.yaml
  '';

  dartEntryPoints = {
    "bin/dapp-store" = "bin/dapp_store.dart";
  };

  pubspecLock = lib.importJSON ./pubspec.lock.json;

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    export CI=true
    export HOME=$(mktemp -d)

    help=$("$out/bin/dapp-store" --help)
    grep -F '  dapp-store --apk-file ' <<< "$help"

    resumeHelp=$("$out/bin/dapp-store" resume --help)
    grep -Fx '  dapp-store resume --release-id <release-id> [--session-id <session-id>]' <<< "$resumeHelp"

    runHook postInstallCheck
  '';

  meta = {
    mainProgram = "dapp-store";
    description = "Portal-backed CLI for publishing dApp versions to the Solana Mobile dApp Store";
    homepage = "https://openbudgetfun.github.io/solana_kit/";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    tags = [
      "cli"
      "dart"
      "solana"
    ];
  };
})
