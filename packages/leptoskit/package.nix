{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.5.1";
  tag = "v${version}";
  system = stdenv.hostPlatform.system;

  # Upstream release target triples. It also publishes Windows and
  # x86_64-darwin archives, which this flake does not expose.
  assets = {
    "aarch64-darwin" = "aarch64-apple-darwin";
    "aarch64-linux" = "aarch64-unknown-linux-musl";
    "x86_64-linux" = "x86_64-unknown-linux-musl";
  };
  target = assets.${system} or (throw "leptoskit: unsupported system ${system}");

  # One archive per official binary group. The `leptoskit` archive ships the
  # CLI twice as `lk` and `leptoskit`; the builds differ only in the command
  # name they embed, so both are installed to keep each name's help and shell
  # completions faithful. The four `leptoskit-cloud-*` archives are the
  # LeptosKit Cloud servers.
  components = [
    "leptoskit"
    "leptoskit-cloud-control"
    "leptoskit-cloud-notifications"
    "leptoskit-cloud-platform"
    "leptoskit-cloud-worker"
  ];

  binaries = [
    "lk"
    "leptoskit"
    "leptoskit-cloud-control"
    "leptoskit-cloud-notifications"
    "leptoskit-cloud-platform"
    "leptoskit-cloud-worker"
  ];

  # Keyed `<component>-<target>` so scripts/update can refresh the whole set
  # through its generic keyed-hash updater. Only published archives are
  # pinned: the updater resolves `releases/latest`, which skips drafts and
  # prereleases, so a tag cannot be pinned before its assets are public.
  hashes = {
    "leptoskit-aarch64-apple-darwin" = "sha256-ljaX62y3Lk7Q2y366iRWwJXG60OzuG4ilzvlZDg42cA=";
    "leptoskit-aarch64-unknown-linux-musl" = "sha256-a/nwU395a9VPT5swBq0DqKsTHLNZ1o8+/gaTbKgG8JM=";
    "leptoskit-x86_64-unknown-linux-musl" = "sha256-Q2xMDlxRH8Uc+bt0JwPFZy3nd1TtGrIEtBe2TzZk028=";
    "leptoskit-cloud-control-aarch64-apple-darwin" =
      "sha256-bjKq5TijP74WHBg0DD2PH3y32yV+G21pUtdOTmEf/p4=";
    "leptoskit-cloud-control-aarch64-unknown-linux-musl" =
      "sha256-X8hZ0w4rkfyVUac+U55YDC7emvmoO7EFP1tjirC2QSI=";
    "leptoskit-cloud-control-x86_64-unknown-linux-musl" =
      "sha256-bar+xT5PsMJ25PjahLeWstQ0DxgDKF6LgBd0hNmleDs=";
    "leptoskit-cloud-notifications-aarch64-apple-darwin" =
      "sha256-OmYnE9ut4zE4msUegYk4WVceAHgB4nLXFP/LrPIcSU4=";
    "leptoskit-cloud-notifications-aarch64-unknown-linux-musl" =
      "sha256-avWoBGAErPPVhkZ9JDVPmyAIGVkuOs4sGYNTGKcgibU=";
    "leptoskit-cloud-notifications-x86_64-unknown-linux-musl" =
      "sha256-gi1LV2/j2OihBgN2H8S1T9V9b6pH5fs6XRDREJ85EGE=";
    "leptoskit-cloud-platform-aarch64-apple-darwin" =
      "sha256-mPAEWi3bHEC6yLTIhgvqvGjtdLvmGtZdceOfHEUApLo=";
    "leptoskit-cloud-platform-aarch64-unknown-linux-musl" =
      "sha256-83skiyXeIEWYSx2ahbzVVUoNXb00iAM/JgHOJO4fHLw=";
    "leptoskit-cloud-platform-x86_64-unknown-linux-musl" =
      "sha256-cSRcyZviBBoVC81KVbOwGT5qLcczhe/XH4XJyiKmq4A=";
    "leptoskit-cloud-worker-aarch64-apple-darwin" =
      "sha256-8FS9Fet28CCadDLdU6BKevdPGscaiitOqphuTi8rIFE=";
    "leptoskit-cloud-worker-aarch64-unknown-linux-musl" =
      "sha256-4mk1xN+AMkrOE0GdmoMNsv+ivXhgHmCBvFT9hID91Uk=";
    "leptoskit-cloud-worker-x86_64-unknown-linux-musl" =
      "sha256-O+MGHDN2w5q7/mxLH0lqhJTExX19ohStx06ngCXzKhU=";
  };

  archives = map (
    component:
    fetchurl {
      url = "https://github.com/leptoskit/leptoskit/releases/download/${tag}/${component}-${target}-${tag}.tar.gz";
      hash = hashes."${component}-${target}";
    }
  ) components;
in
stdenv.mkDerivation {
  pname = "leptoskit";
  inherit version;

  # Each archive is a flat tarball with one or two binaries and no top-level
  # directory, so they all unpack into the same tree without colliding.
  inherit archives;
  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p unpack
    for archive in $archives; do
      tar -xzf "$archive" -C unpack
    done

    for binary in ${lib.concatStringsSep " " binaries}; do
      install -Dm755 "unpack/$binary" "$out/bin/$binary"
    done

    runHook postInstall
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck

    checkVersion() {
      actualVersion=$("$out/bin/$1" --version)
      printf '%s: %s\n' "$1" "$actualVersion"
      test "$actualVersion" = "$2 ${version}"
    }

    # `lk` embeds the package name rather than its own alias.
    checkVersion lk leptoskit
    checkVersion leptoskit leptoskit
    checkVersion leptoskit-cloud-control leptoskit-cloud-control
    checkVersion leptoskit-cloud-notifications leptoskit-cloud-notifications
    checkVersion leptoskit-cloud-platform leptoskit-cloud-platform
    checkVersion leptoskit-cloud-worker leptoskit-cloud-worker

    runHook postInstallCheck
  '';

  meta = {
    description = "Rust toolkit for Leptos web and native apps, with LeptosKit Cloud servers";
    homepage = "https://github.com/leptoskit/leptoskit";
    license = lib.licenses.unlicense;
    mainProgram = "lk";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
  };
}
