{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  cairo,
  desktop-file-utils,
  glib,
  graphene,
  gtk4,
  makeWrapper,
  pango,
  wrapGAppsHook4,
  xdg-utils,
}:

let
  version = "1.4.0";
  tag = "v${version}";

  # Upstream has no Intel macOS build of the app, only of the command.
  target =
    {
      "aarch64-darwin" = "aarch64-apple-darwin";
      "aarch64-linux" = "aarch64-unknown-linux-gnu";
      "x86_64-linux" = "x86_64-unknown-linux-gnu";
    }
    .${stdenv.hostPlatform.system}
      or (throw "openbudget-app: unsupported system ${stdenv.hostPlatform.system}");

  hashes = {
    "aarch64-apple-darwin" = "sha256-Oqx7JyQtqOap7gC80BoHqOddyhH+Q8V02+Tk0S5sZzY=";
    "aarch64-unknown-linux-gnu" = "sha256-S0LxFkquE3amVUum4t3/l3z8vrUTchYftFRQXNn417I=";
    "x86_64-unknown-linux-gnu" = "sha256-S6aCv8Icgs/pHxztBaXC+UA/2E9AtzUHejcEMoHayhk=";
  };

  # The app's own copy of the `openbudget` command, as the install check runs it.
  checkedCommand =
    if stdenv.hostPlatform.isDarwin then
      "\"$checkedApp\"/Contents/Helpers/openbudget"
    else
      "$out/bin/openbudget";
in
stdenv.mkDerivation {
  pname = "openbudget-app";
  inherit version;

  src = fetchurl {
    url = "https://github.com/openbudgetfun/openbudget/releases/download/${tag}/openbudget-app-${target}-${tag}.tar.gz";
    hash = hashes.${target};
  };

  sourceRoot = ".";

  nativeBuildInputs = [
    makeWrapper
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    autoPatchelfHook
    wrapGAppsHook4
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    cairo
    glib
    graphene
    gtk4
    pango
    stdenv.cc.cc.lib
  ];

  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ desktop-file-utils ];

  dontConfigure = true;
  dontBuild = true;
  # Released binaries are already stripped.
  dontStrip = true;
  # The macOS app is signed and notarized; any change to it breaks the seal.
  dontFixup = stdenv.hostPlatform.isDarwin;
  # The hook would wrap the static command too; only the app needs GTK's
  # environment, so preFixup wraps it alone.
  dontWrapGApps = true;

  installPhase = ''
    runHook preInstall
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p $out/Applications $out/bin
    cp -R OpenBudget.app $out/Applications/
    ln -s $out/Applications/OpenBudget.app/Contents/Helpers/openbudget $out/bin/openbudget
    makeWrapper $out/Applications/OpenBudget.app/Contents/MacOS/App $out/bin/openbudget-app
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    mkdir -p $out
    cp -R bin lib share $out/
  ''
  + ''
    runHook postInstall
  '';

  # The app finds its assets and the command relative to its own executable,
  # so the wrapper replaces upstream's bin symlink and leaves lib/ as it is.
  preFixup = ''
    rm $out/bin/openbudget-app
    makeWrapper $out/lib/openbudget/openbudget-app $out/bin/openbudget-app \
      "''${gappsWrapperArgs[@]}" \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''

    # Check a copy: once the signed app in $out has been run or validated, Nix
    # hangs for ever before it registers the path.
    checkedApp=$(mktemp -d)/OpenBudget.app
    cp -R $out/Applications/OpenBudget.app "$checkedApp"
  ''
  + ''

    actualVersion=$(${checkedCommand} --version)
    echo "$actualVersion"
    test "$actualVersion" = "openbudget ${version}"
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    desktop-file-validate $out/share/applications/com.openbudget.app.desktop
    test -f $out/share/icons/hicolor/128x128/apps/com.openbudget.app.png
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''

    # Signed by KickJump Limited. A sandboxed build cannot start codesign
    # (exit 126 or 127), which says nothing about the signature.
    status=0
    /usr/bin/codesign --verify --deep --strict --verbose=2 \
      -R '=anchor apple generic and certificate leaf[subject.OU] = "3DM9TGDHP3"' \
      "$checkedApp" || status=$?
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
    description = "OpenBudget desktop app for envelope budgeting, books and tax preparation";
    homepage = "https://openbudget.fun";
    changelog = "https://github.com/openbudgetfun/openbudget/releases/tag/${tag}";
    license = lib.licenses.asl20;
    mainProgram = "openbudget-app";
    # The app comes with its own `openbudget` command. The standalone package
    # has the default priority of 5, so it wins when both are installed.
    priority = 6;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "finance"
      "gui"
    ];
  };
}
