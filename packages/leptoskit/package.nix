{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.5.0";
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
    "leptoskit-aarch64-apple-darwin" = "sha256-xilZRu7SFg/Lf90No6QHSxOMsAkiX0xsRL1sF/Pv8Vw=";
    "leptoskit-aarch64-unknown-linux-musl" = "sha256-l24YQEAVQSimU7oTpqQZgmw6rz6oz6i4X8dXEEapWH0=";
    "leptoskit-x86_64-unknown-linux-musl" = "sha256-35RGaq4dFSzO/ul6/yheV39IKY5RRaUx1djTtCa+s6s=";
    "leptoskit-cloud-control-aarch64-apple-darwin" =
      "sha256-LZ558PBFiVbdmEp1tD5LOM9CloaabzvHjiPSGFMcEdM=";
    "leptoskit-cloud-control-aarch64-unknown-linux-musl" =
      "sha256-QPe+HXCoGIBlmhs2P6ZSxqFuoAnGm2jypQIRgU32n3U=";
    "leptoskit-cloud-control-x86_64-unknown-linux-musl" =
      "sha256-ZGIf+jN/mXoxsH3JNGoYLcE32dUtgBUk8clw3dE+Dcs=";
    "leptoskit-cloud-notifications-aarch64-apple-darwin" =
      "sha256-VyqHZZXNtY37OVoDmuuoylVs+cTWEZIhTdCVkw8oor0=";
    "leptoskit-cloud-notifications-aarch64-unknown-linux-musl" =
      "sha256-VHdxrh+XP0VR44YYGJZDe9VgamiymaURvWjIn2GKbBE=";
    "leptoskit-cloud-notifications-x86_64-unknown-linux-musl" =
      "sha256-uZe+RfmCpdFEKBEcXYTECO7antsPX2YlfnSxh0BKXs8=";
    "leptoskit-cloud-platform-aarch64-apple-darwin" =
      "sha256-yveCnrHgWWV2o/8TiFqw9tSML+xMfNLPV8XNx3ttTxg=";
    "leptoskit-cloud-platform-aarch64-unknown-linux-musl" =
      "sha256-nXjAHzImON7SSTABB+ygdh6+C4KpHA2608oaaMdXbj8=";
    "leptoskit-cloud-platform-x86_64-unknown-linux-musl" =
      "sha256-4cYYQw3SfKzyYS/namJTEmTpG2EGa2ogpaB8f5VzRdU=";
    "leptoskit-cloud-worker-aarch64-apple-darwin" =
      "sha256-dSVzTXuNsczr6j9+ml6aQbTUG1fnFQckOfcbgy9VT9E=";
    "leptoskit-cloud-worker-aarch64-unknown-linux-musl" =
      "sha256-lFNezPVIESDGKp8QhpyHPguUdph/4QNzE0JackB2siE=";
    "leptoskit-cloud-worker-x86_64-unknown-linux-musl" =
      "sha256-I/BZIaOpN85ybtKdpkgYOirCYqcwYnCtbvsGCfdmI2E=";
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
