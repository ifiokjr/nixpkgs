{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  channel ? "stable",
  overrideVersion ? null,
  # Keyed by the upstream release asset suffix; the updater rewrites this
  # record alongside `version`.
  t3codeHashes ? {
    "darwin-arm64" = "sha256-h/hNL8zm3cO62jNzuzL6whaJIxCmt+iJH28svkCQ8m0=";
    "linux-arm64" = "sha256-LKcEN/o+WrAdsMn5eo1KjpzV93SBVSKBZTbxum7Qm7U=";
    "linux-x64" = "sha256-8OEXyh/ZMZphYdtDL5nbf1HvJtWeHv213TAB6rl/dbI=";
  },
}:

let
  pname = if channel == "nightly" then "t3code-nightly" else "t3code";
  version = "0.1.18";
  resolvedVersion = if overrideVersion == null then version else overrideVersion;

  # Upstream ships no Intel macOS CLI archive; the desktop app is the supported
  # path there.
  assetSuffix =
    {
      "aarch64-darwin" = "darwin-arm64";
      "aarch64-linux" = "linux-arm64";
      "x86_64-linux" = "linux-x64";
    }
    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");

  archive = "t3-${resolvedVersion}-${assetSuffix}.tar.gz";
in
stdenv.mkDerivation {
  inherit pname;
  version = resolvedVersion;

  src = fetchurl {
    url = "https://github.com/pingdotgg/t3code/releases/download/v${resolvedVersion}/${archive}";
    hash = t3codeHashes.${assetSuffix} or lib.fakeHash;
  };

  # Linux archives unpack to `t3-<assetSuffix>` (since 0.1.18) while macOS
  # archives unpack to `t3-<version>-<assetSuffix>`; accept whichever directory
  # is present.
  setSourceRoot = ''
    for candidate in "t3-${resolvedVersion}-${assetSuffix}" "t3-${assetSuffix}"; do
      if [ -d "$candidate" ]; then
        sourceRoot="$candidate"
        break
      fi
    done
    if [ -z "''${sourceRoot:-}" ]; then
      echo "t3code: expected unpacked directory t3-${resolvedVersion}-${assetSuffix} or t3-${assetSuffix}" >&2
      exit 1
    fi
  '';

  dontConfigure = true;
  dontBuild = true;
  # The macOS executables are code-signed, and the Linux `t3` carries its
  # application payload in a `.note.node.sea` PT_NOTE segment.
  dontStrip = true;
  # Around 2600 bundled files carry shebangs that are never used as entry
  # points; rewriting them all only costs build time.
  dontPatchShebangs = true;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  # Linux archives ship musl builds of the native addons next to the glibc
  # ones. `detect-libc` picks one at runtime, so the musl copies are never
  # loaded on a glibc system. Older addons NEEDED `libc.so`; newer ones
  # (ffi-rs, koffi) NEEDED `libc.musl-<arch>.so.1`. Neither resolves here.
  # `libvulkan.so.1` belongs to the optional ggml transcription backend. The
  # CPU backend is what runs when no Vulkan ICD is installed, same as the
  # other optional host libraries in this repo (libcuda, liblttng-ust).
  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
    "libc.so"
    "libc.musl-*.so.*"
    "libvulkan.so.1"
  ];

  installPhase = ''
    runHook preInstall

    # `t3` resolves `client/`, `node_modules/` and `resource-monitor/` relative
    # to its own real path, so the bundle has to stay intact and `bin/t3` has to
    # be a symlink into it — the layout upstream's install script uses.
    mkdir -p $out/libexec/t3 $out/bin
    cp -R . $out/libexec/t3/

    chmod +x $out/libexec/t3/t3
    chmod +x $out/libexec/t3/resource-monitor/*/t3-resource-monitor
    # node-pty ships this helper without an executable bit and forks it at
    # runtime from a read-only store path, so set it here.
    for helper in \
      $out/libexec/t3/node_modules/node-pty/prebuilds/${assetSuffix}/spawn-helper \
      $out/libexec/t3/node_modules/node-pty/build/Release/spawn-helper; do
      if [ -f "$helper" ]; then chmod +x "$helper"; fi
    done

    ln -s $out/libexec/t3/t3 $out/bin/t3

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    $out/bin/t3 --version

    runHook postInstallCheck
  '';

  meta = {
    description = "Control surface for the coding agents running on your machine";
    longDescription = ''
      T3 Code runs a local server that drives the coding agents already
      installed on the machine (Claude Code, Codex, Cursor, Grok Build,
      OpenCode and Antigravity) and serves a local web app alongside a pairing
      endpoint for its mobile and desktop clients.

      This installs the self-contained upstream CLI archive, which bundles the
      server, the web client and its native addons. At least one supported
      provider has to be installed and authenticated before use.
    '';
    homepage = "https://t3.codes";
    changelog = "https://github.com/pingdotgg/t3code/releases/tag/v${resolvedVersion}";
    license = lib.licenses.mit;
    mainProgram = "t3";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [
      "aarch64-linux"
      "x86_64-linux"
      "aarch64-darwin"
    ];
    tags = [
      "cli"
      "agent"
      "ai"
    ];
  };
}
