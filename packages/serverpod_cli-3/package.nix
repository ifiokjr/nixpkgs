{
  lib,
  buildDartApplication,
  fetchFromGitHub,
  yq-go,
  versionCheckHook,
  writableTmpDirAsHomeHook,
}:

buildDartApplication rec {
  pname = "serverpod_cli-3";
  version = "3.4.14";

  src = fetchFromGitHub {
    owner = "serverpod";
    repo = "serverpod";
    tag = version;
    hash = "sha256-uqIeQCSUvrHMxbUrwSH5SGbsJY9BgmwW4+6RFRu9jCo=";
  };

  sourceRoot = "${src.name}/tools/serverpod_cli";

  dartEntryPoints = {
    "bin/serverpod" = "bin/serverpod_cli.dart";
  };

  pubspecLock = lib.importJSON ./pubspec.lock.json;

  nativeBuildInputs = [ yq-go ];

  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];

  doInstallCheck = true;
  versionCheckKeepEnvironment = "HOME";

  preBuild = ''
    substituteInPlace lib/src/generated/version.dart \
      --replace-fail "const productionMode = false;" "const productionMode = true;"

    # Dart 3.13+ rejects the `final` modifier on normal parameters (primary
    # constructors changed its meaning). The 3.x lockfile now requires Dart
    # >=3.13.0, while serverpod_cli 3.4.x still has `final` on these
    # parameters (fixed upstream in 4.x). Use --replace-quiet so future 3.x
    # releases that drop `final` upstream still build.
    substituteInPlace lib/src/commands/analyze_pubspecs.dart \
      --replace-quiet "final Configuration<AnalyzePubspecsOption> commandConfig," "Configuration<AnalyzePubspecsOption> commandConfig,"
    substituteInPlace lib/src/commands/create_migration.dart \
      --replace-quiet "final Configuration<CreateMigrationOption> commandConfig," "Configuration<CreateMigrationOption> commandConfig,"
    substituteInPlace lib/src/commands/create_repair_migration.dart \
      --replace-quiet "final Configuration<CreateRepairMigrationOption> commandConfig," "Configuration<CreateRepairMigrationOption> commandConfig,"
    substituteInPlace lib/src/commands/language_server.dart \
      --replace-quiet "final Configuration<LanguageServerOption> commandConfig," "Configuration<LanguageServerOption> commandConfig,"
    substituteInPlace lib/src/commands/upgrade.dart \
      --replace-quiet "final Configuration commandConfig," "Configuration commandConfig,"
    substituteInPlace lib/src/commands/version.dart \
      --replace-quiet "final Configuration commandConfig" "Configuration commandConfig"
    substituteInPlace lib/src/util/browser_launcher.dart \
      --replace-quiet "final Uri url" "Uri url"

    yq -i 'del(.dependency_overrides)' pubspec.yaml
  '';

  meta = {
    mainProgram = "serverpod";
    homepage = "https://serverpod.dev";
    description = "Command line tools for Serverpod (3.x track)";
    longDescription = ''
      Serverpod is a next-generation app and web server built for the Flutter
      community. The CLI creates projects, generates protocol code, and manages
      Serverpod development workflows.

      This is the 3.x track. The default `serverpod` / `serverpod-cli` /
      `serverpod_cli` aliases resolve to `serverpod_cli-4`.
    '';
    changelog = "https://raw.githubusercontent.com/serverpod/serverpod/${version}/CHANGELOG.md";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.unix;
    tags = [
      "cli"
      "dart"
      "flutter"
      "server"
    ];
  };
}
