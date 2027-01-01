{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  patchelf,
  makeWrapper,
  ffmpeg,
  hwloc,
  zlib,
}:

let
  version = "0.9.11";

  platformSuffix =
    {
      aarch64-darwin = "darwin-arm64";
      x86_64-linux = "linux-x64";
    }
    .${stdenv.hostPlatform.system}
      or (throw "vork: unsupported platform ${stdenv.hostPlatform.system}");

  hashes = {
    "darwin-arm64" = "sha256-FBIELNwrIDcIXOYrr1J31XBWh1n77CVFk/oDQN3XrMo=";
    "linux-x64" = "sha256-oXn6tiySK+ehM4qj8nNLwKWAli9MfoGMSQBSClYjF54=";
  };
in
stdenv.mkDerivation {
  pname = "vork";
  inherit version;

  src = fetchurl {
    url = "https://github.com/voyager-so/vork/releases/download/v${version}/vork-${version}-${platformSuffix}.tar.xz";
    hash = hashes.${platformSuffix};
  };

  # The archive is a self-contained runtime tree: `vork` locates shaders,
  # libraries, the SDK, OIDN, Slang, take-io and the bundled examples beside
  # its own resolved executable path. Keep the whole tree together under
  # libexec and expose only a wrapper in bin.
  dontBuild = true;
  dontStrip = true;
  sourceRoot = ".";

  nativeBuildInputs = [
    makeWrapper
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    autoPatchelfHook
    patchelf
  ];

  # libstdc++/libgcc for the Rust and C++ binaries, hwloc for OIDN's TBB
  # bindings, zlib for the Unified Runtime loader.
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    stdenv.cc.cc.lib
    hwloc
    zlib
  ];

  # The optional CUDA, ROCm and Level Zero denoiser backends are loaded only
  # when the host provides the matching GPU driver. The CPU path works
  # without them.
  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
    "libcuda.so.1"
    "libamdhip64.so.7"
    "libze_loader.so.1"
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/libexec $out/bin
    cp -a . $out/libexec/vork

    # vork shells out to ffmpeg to mux video and audio. Nix owns updates, and
    # the upstream notifier only recommends its curl installer, so silence it.
    makeWrapper $out/libexec/vork/vork $out/bin/vork \
      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
      --set-default VORK_NO_UPDATE_NOTIFIER 1

    runHook postInstall
  '';

  # Run the ELF relocation here rather than through autoPatchelfHook's own
  # postFixup hook: that hook rewrites each RPATH it touches, which would drop
  # the $ORIGIN entries appended below. Point the bundled OIDN and Slang
  # libraries at their sibling directories so the tree stays relocatable.
  dontAutoPatchelf = true;
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    autoPatchelf $out

    find $out/libexec/vork/oidn/lib -maxdepth 1 -type f -name '*.so*' -print0 \
      | while IFS= read -r -d "" so; do
          patchelf --add-rpath '$ORIGIN' "$so"
        done

    for bin in vork vork-slang-filesystem vork-take-io; do
      patchelf --add-rpath '$ORIGIN:$ORIGIN/oidn/lib:$ORIGIN/slang/lib' "$out/libexec/vork/$bin"
    done
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    export HOME="$TMPDIR/home"
    export XDG_CACHE_HOME="$TMPDIR/cache"
    export VORK_NO_UPDATE_NOTIFIER=1
    mkdir -p "$HOME" "$XDG_CACHE_HOME"

    $out/bin/vork --version | grep -F "${version}"
    $out/bin/vork help > /dev/null
    $out/bin/vork init "$TMPDIR/shot"
    $out/bin/vork check "$TMPDIR/shot/scene.json"

    runHook postInstallCheck
  '';

  meta = {
    description = "3D, VFX and motion graphics renderer for AI agents";
    longDescription = ''
      vork renders 2D and 3D scene JSON on the GPU. Agents write the scene as
      code, render a preview, inspect the frame and revise it, so the output is
      rendered from a versionable scene file rather than generated video.

      One engine covers path tracing, 2D titles and charts, rigid bodies,
      fluids, smoke, terrain and glTF import. The optional OpenUSD and OpenVDB
      readers install beside the executable and are not available from the
      read-only Nix store. Scenes are authored with `vork init`, validated with
      `vork check`, and rendered with `vork render`; `vork help` documents the
      scene format and the Python and TypeScript SDKs ship in the package.

      This package installs the prebuilt upstream release and wraps the binary
      with ffmpeg for video and audio muxing.
    '';
    homepage = "https://vork.world/";
    # The vork Preview License is source-available: free for any use including
    # commercial work, but distributing modified versions is forbidden. This
    # package relocates the bundled Linux ELF files, so its output should not
    # be published to a public binary cache. LICENSE, NOTICE and licenses/ stay
    # in libexec/vork.
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "aarch64-darwin"
      "x86_64-linux"
    ];
    mainProgram = "vork";
    tags = [
      "3d"
      "cli"
      "animation"
      "graphics"
      "rendering"
      "vfx"
    ];
    maintainers = [ ];
  };
}
