{
  lib,
  buildDartApplication,
  fetchFromGitHub,
}:

buildDartApplication (finalAttrs: {
  pname = "melos";
  version = "8.11.1";

  src = fetchFromGitHub {
    owner = "invertase";
    repo = "melos";
    tag = "melos-v${finalAttrs.version}";
    hash = "sha256-8HvoDYthFxeg7DEWsbqCKv3l0b7+EebWGEkbvXhMq8g=";
  };

  patches = [
    ./add-generic-main.patch
  ];

  pubspecLock = lib.importJSON ./pubspec.lock.json;

  preBuild = ''
    substituteInPlace packages/melos/bin/melos.dart \
      --replace-fail '@out@' "$out" \
      --replace-fail '@version@' '${finalAttrs.version}'
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    # Dart CLIs prompt for analytics consent on first run and expect a
    # writable home; provide both so the check stays non-interactive in the
    # build sandbox.
    export CI=true
    export HOME=$(mktemp -d)
    $out/bin/melos --version
    runHook postInstallCheck
  '';

  meta = {
    homepage = "https://github.com/invertase/melos";
    description = "Tool for managing Dart and Flutter projects with multiple packages";
    mainProgram = "melos";
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    tags = [
      "cli"
      "dart"
      "flutter"
      "monorepo"
    ];
  };
})
