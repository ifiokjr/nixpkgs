{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.5.2";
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
    "leptoskit-aarch64-apple-darwin" = "sha256-AiWRF8J+neBtfqr3L/P6yerORMnRpROJuvDjDJkDU0o=";
    "leptoskit-aarch64-unknown-linux-musl" = "sha256-ThNmZV0ajSMi8/kw/YjAiE5fyA47K8WrXIl1Ha7xIrs=";
    "leptoskit-x86_64-unknown-linux-musl" = "sha256-JZaoj4jNQ01b7WQIsHAKKl6thMZdQFBGESSL3DqOLME=";
    "leptoskit-cloud-control-aarch64-apple-darwin" =
      "sha256-kr6Nuo0MqEnw+7yjYzseVpCEBhwqbn6BNqkmlUxfaus=";
    "leptoskit-cloud-control-aarch64-unknown-linux-musl" =
      "sha256-wmNbRADj7ju8+r0UbNAr1NV4sgA9R+9L4tEU6UITc5c=";
    "leptoskit-cloud-control-x86_64-unknown-linux-musl" =
      "sha256-p7XuRnfQLrVdu8RnZEeYVKW2hnfaiNLd4R2qt1wMtvw=";
    "leptoskit-cloud-notifications-aarch64-apple-darwin" =
      "sha256-7pOrHjP1KGHkIyqIvkuZzkbUE4zh7pR2+HpgqjL6MSw=";
    "leptoskit-cloud-notifications-aarch64-unknown-linux-musl" =
      "sha256-v7UeKJHX5iuxJ8E/QZp3ykwUa9XnjBy3icDebBufXhk=";
    "leptoskit-cloud-notifications-x86_64-unknown-linux-musl" =
      "sha256-/m/XmPLd+3Qyh+dXnlJz60LwlRzVuUiJ1SlLkRoy3JY=";
    "leptoskit-cloud-platform-aarch64-apple-darwin" =
      "sha256-w18oI1evBOcVGPjpe+Sa4MIS8GsZD18vXvWwb19WMf8=";
    "leptoskit-cloud-platform-aarch64-unknown-linux-musl" =
      "sha256-lcP5D+C61zIlvWw4YWUiHVUhZyVcf1QBc2QkK3Lg+pM=";
    "leptoskit-cloud-platform-x86_64-unknown-linux-musl" =
      "sha256-F6sZt0hNwyoiSU2HimPqoZQOwJFsbwEkBw8Bt1h9UXY=";
    "leptoskit-cloud-worker-aarch64-apple-darwin" =
      "sha256-0mTb3kqdzWD6JckmvwaN/ucvyCnGaZyRnv7AQtFp/yo=";
    "leptoskit-cloud-worker-aarch64-unknown-linux-musl" =
      "sha256-Y2zcG01TCcP2thFOQCCwSqfgagU59qisOv0NhTDyUaU=";
    "leptoskit-cloud-worker-x86_64-unknown-linux-musl" =
      "sha256-jNf0O9igb7gR0AwzQCqaUUfXfRO0M0NVtpEK+x0a4HY=";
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
