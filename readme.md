<p align="center">
  <img src="docs/logo.svg" width="104" alt="ifiokjr/nixpkgs logo: a cream parcel stamped with a snowflake" />
</p>

# nixpkgs

[![CI](https://github.com/ifiokjr/nixpkgs/actions/workflows/ci.yml/badge.svg)](https://github.com/ifiokjr/nixpkgs/actions/workflows/ci.yml) [![Nix Flake](https://img.shields.io/badge/nix-flake-blue?logo=nixos)](https://nixos.wiki/wiki/Flakes) [![License](https://img.shields.io/github/license/ifiokjr/nixpkgs)](https://github.com/ifiokjr/nixpkgs/blob/main/LICENSE)

Additional Nix packages not yet available in [nixpkgs](https://github.com/NixOS/nixpkgs). Includes macOS GUI applications, standalone CLI tools, pre-built release packages, and Rust crates built from source.

## packages

| Package                                                                                              | Version                                                                                                              | Platforms                  | Description                                                                             |
| ---------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------- | --------------------------------------------------------------------------------------- |
| [agave](#agave), [agave_4](#agave)                                                                   | <!-- {~v_agave:"{{ v.agave_4_5 }}"} -->4.5.0-rc.1<!-- {/v_agave} -->                                                 | linux (x64), macos (arm64) | Solana validator client and CLI toolchain by Anza (default and 4.x alias for agave-4_5) |
| [agave-5_0](#agave), [agave-5](#agave), [agave_5](#agave)                                            | <!-- {~v_agave_5_0:"{{ v.agave_5_0 }}"} -->5.0.0-alpha.1<!-- {/v_agave_5_0} -->                                      | linux (x64), macos (arm64) | Agave 5.0 pre-release track (opt-in only; default `agave` stays on 4.x)                 |
| [agave-4_5](#agave)                                                                                  | <!-- {~v_agave_4_5:"{{ v.agave_4_5 }}"} -->4.5.0-rc.1<!-- {/v_agave_4_5} -->                                         | linux (x64), macos (arm64) | Agave pinned to the latest published 4.5.x release (newest track)                       |
| [agave-4_4](#agave)                                                                                  | <!-- {~v_agave_4_4:"{{ v.agave_4_4 }}"} -->4.4.2<!-- {/v_agave_4_4} -->                                              | linux (x64), macos         | Agave pinned to the latest 4.4.x release                                                |
| [agave-4_3](#agave)                                                                                  | <!-- {~v_agave_4_3:"{{ v.agave_4_3 }}"} -->4.3.2<!-- {/v_agave_4_3} -->                                              | linux (x64), macos         | Agave pinned to the latest 4.3.x release                                                |
| [agave-4_2](#agave)                                                                                  | <!-- {~v_agave_4_2:"{{ v.agave_4_2 }}"} -->4.2.2<!-- {/v_agave_4_2} -->                                              | linux (x64), macos         | Agave pinned to the latest 4.2.x release                                                |
| [agave-4_1](#agave)                                                                                  | <!-- {~v_agave_4_1:"{{ v.agave_4_1 }}"} -->4.1.2<!-- {/v_agave_4_1} -->                                              | linux (x64), macos         | Agave pinned to the latest 4.1.x release                                                |
| [agave-4_0](#agave)                                                                                  | <!-- {~v_agave_4_0:"{{ v.agave_4_0 }}"} -->4.0.3<!-- {/v_agave_4_0} -->                                              | linux (x64), macos         | Agave pinned to the latest 4.0.x release                                                |
| [agave-3_1](#agave)                                                                                  | <!-- {~v_agave_3_1:"{{ v.agave_3_1 }}"} -->3.1.14<!-- {/v_agave_3_1} -->                                             | linux (x64), macos         | Agave pinned to the latest 3.1.x release                                                |
| [agave-3_0](#agave)                                                                                  | <!-- {~v_agave_3_0:"{{ v.agave_3_0 }}"} -->3.0.14<!-- {/v_agave_3_0} -->                                             | linux (x64), macos         | Agave pinned to the latest 3.0.x release                                                |
| [agave-2_3](#agave)                                                                                  | <!-- {~v_agave_2_3:"{{ v.agave_2_3 }}"} -->2.3.13<!-- {/v_agave_2_3} -->                                             | linux (x64), macos         | Agave pinned to the latest 2.3.x release                                                |
| [agave-2_2](#agave)                                                                                  | <!-- {~v_agave_2_2:"{{ v.agave_2_2 }}"} -->2.2.20<!-- {/v_agave_2_2} -->                                             | linux (x64), macos         | Agave pinned to the latest 2.2.x release                                                |
| [agave-2_0](#agave)                                                                                  | <!-- {~v_agave_2_0:"{{ v.agave_2_0 }}"} -->2.0.25<!-- {/v_agave_2_0} -->                                             | linux (x64), macos         | Agave pinned to the latest 2.0.x release                                                |
| [agave-2_1](#agave)                                                                                  | <!-- {~v_agave_2_1:"{{ v.agave_2_1 }}"} -->2.1.21<!-- {/v_agave_2_1} -->                                             | linux (x64), macos         | Agave pinned to the latest 2.1.x release                                                |
| [antigravity-cli](#antigravity-cli), [agy](#antigravity-cli)                                         | <!-- {~v_antigravity_cli:"{{ v.antigravity_cli }}"} -->1.6.6<!-- {/v_antigravity_cli} -->                            | linux, macos               | Google Antigravity CLI (agy) - AI coding assistant for the terminal                     |
| [cargo-clean-all](#cargo-clean-all)                                                                  | <!-- {~v_cargo_clean_all:"{{ v.cargo_clean_all }}"} -->0.6.6<!-- {/v_cargo_clean_all} -->                            | linux, macos               | Recursively clean Cargo projects in a directory that match selected criteria            |
| [cargo-interactive-update](#cargo-interactive-update)                                                | <!-- {~v_cargo_interactive_update:"{{ v.cargo_interactive_update }}"} -->0.6.2<!-- {/v_cargo_interactive_update} --> | linux, macos               | A cargo extension to update direct dependencies interactively                           |
| [codex-cli](#codex-cli)                                                                              | <!-- {~v_codex_cli:"{{ v.codex_cli }}"} -->0.180.0<!-- {/v_codex_cli} -->                                            | linux, macos               | OpenAI Codex CLI - AI coding assistant for the terminal                                 |
| [deno](#deno)                                                                                        | <!-- {~v_deno:"{{ v.deno }}"} -->2.9.10<!-- {/v_deno} -->                                                            | linux, macos               | A modern runtime for JavaScript and TypeScript (with SHA-256SUMS verification)          |
| [devenv](#devenv)                                                                                    | <!-- {~v_devenv:"{{ v.devenv }}"} -->2.5.0<!-- {/v_devenv} -->                                                       | linux, macos (arm64)       | Fast, Declarative, Reproducible, and Composable Developer Environments                  |
| [flutter-launcher-icons](#flutter_launcher_icons), [flutter_launcher_icons](#flutter_launcher_icons) | <!-- {~v_flutter_launcher_icons:"{{ v.flutter_launcher_icons }}"} -->0.14.4<!-- {/v_flutter_launcher_icons} -->      | linux, macos               | Generate launcher icons for Flutter apps                                                |
| [flutter-native-splash](#flutter_native_splash), [flutter_native_splash](#flutter_native_splash)     | <!-- {~v_flutter_native_splash:"{{ v.flutter_native_splash }}"} -->2.4.8<!-- {/v_flutter_native_splash} -->          | linux, macos               | Generate native splash screens for Flutter apps                                         |
| [dylint](#dylint)                                                                                    | <!-- {~v_dylint:"{{ v.dylint }}"} -->6.8.0<!-- {/v_dylint} -->                                                       | linux, macos               | Dylint tools for running Rust lints and building Dylint libraries                       |
| [godot](#godot)                                                                                      | <!-- {~v_godot:"{{ v.godot }}"} -->4.7.2-stable<!-- {/v_godot} -->                                                   | linux, macos               | Free and open-source 2D and 3D game engine                                              |
| [gpg-suite](#gpg-suite)                                                                              | <!-- {~v_gpg_suite:"{{ v.gpg_suite }}"} -->2023.3<!-- {/v_gpg_suite} -->                                             | macos                      | GPG Suite - encryption, signing, and key management                                     |
| [herdr](#herdr)                                                                                      | <!-- {~v_herdr:"{{ v.herdr }}"} -->0.9.5<!-- {/v_herdr} -->                                                          | linux, macos               | Terminal agent multiplexer - tmux for coding agents                                     |
| [ironclaw](#ironclaw)                                                                                | <!-- {~v_ironclaw:"{{ v.ironclaw }}"} -->1.4.1<!-- {/v_ironclaw} -->                                                 | linux, macos               | Agent OS focused on privacy, security, and extensibility (NEAR AI)                      |
| [kani](#kani)                                                                                        | <!-- {~v_kani:"{{ v.kani }}"} -->0.69.0<!-- {/v_kani} -->                                                            | linux, macos               | Bit-precise model checker for Rust                                                      |
| [knope](#knope)                                                                                      | <!-- {~v_knope:"{{ v.knope }}"} -->0.24.0<!-- {/v_knope} -->                                                         | linux, macos               | Automate common development tasks (changelogs, releases, versioning)                    |
| [mbx](#mbx)                                                                                          | <!-- {~v_mbx:"{{ v.mbx }}"} -->2.7.1<!-- {/v_mbx} -->                                                                | linux, macos (arm64)       | Shared Cargo build cache reused across worktrees                                        |
| [mdt](#mdt)                                                                                          | <!-- {~v_mdt:"{{ v.mdt }}"} -->0.9.11<!-- {/v_mdt} -->                                                               | linux, macos               | Update markdown content anywhere using comments as template tags                        |
| [melos](#melos), [melos-cli](#melos)                                                                 | <!-- {~v_melos:"{{ v.melos_8 }}"} -->8.11.1<!-- {/v_melos} -->                                                       | linux, macos               | Manage Dart and Flutter monorepos (default = melos_8)                                   |
| [melos_6](#melos)                                                                                    | <!-- {~v_melos_6:"{{ v.melos_6 }}"} -->6.3.3<!-- {/v_melos_6} -->                                                    | linux, macos               | Melos pinned to the latest 6.x release                                                  |
| [melos_7](#melos)                                                                                    | <!-- {~v_melos_7:"{{ v.melos_7 }}"} -->7.8.2<!-- {/v_melos_7} -->                                                    | linux, macos               | Melos pinned to the latest 7.x release                                                  |
| [melos_8](#melos)                                                                                    | <!-- {~v_melos_8:"{{ v.melos_8 }}"} -->8.11.1<!-- {/v_melos_8} -->                                                   | linux, macos               | Melos pinned to the latest 8.x release                                                  |
| [monochange](#monochange)                                                                            | <!-- {~v_monochange:"{{ v.monochange }}"} -->0.27.1<!-- {/v_monochange} -->                                          | linux, macos               | Manage versions and releases for your multiplatform monorepo                            |
| [monostyle](#monostyle)                                                                              | <!-- {~v_monostyle:"{{ v.monostyle }}"} -->0.3.29<!-- {/v_monostyle} -->                                             | linux, macos               | Score the complexity and readability of a codebase, a file, or a function               |
| [nordvpn](#nordvpn)                                                                                  | <!-- {~v_nordvpn:"{{ v.nordvpn }}"} -->10.18.1<!-- {/v_nordvpn} -->                                                  | macos                      | NordVPN macOS client                                                                    |
| [ollama](#ollama)                                                                                    | <!-- {~v_ollama:"{{ v.ollama }}"} -->0.40.26<!-- {/v_ollama} -->                                                     | linux, macos               | Run local LLMs with Ollama via CLI and desktop app                                      |
| [op](#op)                                                                                            | <!-- {~v_op:"{{ v.op }}"} -->2.44.0-beta.02<!-- {/v_op} -->                                                          | linux, macos               | 1Password CLI beta channel with environment support                                     |
| [openbudget](#openbudget)                                                                            | <!-- {~v_openbudget:"{{ v.openbudget }}"} -->1.4.0<!-- {/v_openbudget} -->                                           | linux, macos               | OpenBudget from the terminal, and in the AI app you already use                         |
| [openbudget-app](#openbudget)                                                                        | <!-- {~v_openbudget_app:"{{ v.openbudget_app }}"} -->1.4.0<!-- {/v_openbudget_app} -->                               | linux, macos (arm64)       | OpenBudget desktop app for envelope budgeting, books and tax preparation                |
| [patrol](#patrol_cli), [patrol-cli](#patrol_cli), [patrol_cli](#patrol_cli)                          | <!-- {~v_patrol_cli:"{{ v.patrol_cli }}"} -->4.7.0<!-- {/v_patrol_cli} -->                                           | linux, macos               | Command-line tool for Patrol, a Flutter-native UI testing framework                     |
| [pina](#pina)                                                                                        | <!-- {~v_pina:"{{ v.pina }}"} -->0.27.0<!-- {/v_pina} -->                                                            | linux, macos               | CLI for Pina, a performant Solana smart contract framework                              |
| [pnpm](#pnpm), [pnpm_12](#pnpm), [pnpm-12](#pnpm)                                                    | <!-- {~v_pnpm:"{{ v.pnpm }}"} -->12.31.0<!-- {/v_pnpm} -->                                                           | linux, macos               | Fast, disk-space efficient package manager (default = pnpm_12)                          |
| [pnpm-10](#pnpm)                                                                                     | <!-- {~v_pnpm_10:"{{ v.pnpm_10 }}"} -->10.34.10<!-- {/v_pnpm_10} -->                                                 | linux, macos               | Standalone pnpm pinned to the latest v10 release track                                  |
| [pnpm-11](#pnpm)                                                                                     | <!-- {~v_pnpm_11:"{{ v.pnpm_11 }}"} -->11.29.1<!-- {/v_pnpm_11} -->                                                  | linux, macos               | Standalone pnpm pinned to the latest v11 release track                                  |
| [pnpm-standalone](#pnpm)                                                                             | <!-- {~v_pnpm_standalone:"{{ v.pnpm }}"} -->12.31.0<!-- {/v_pnpm_standalone} -->                                     | linux, macos               | Fast, disk-space efficient package manager (no Node.js dependency)                      |
| [racket-minimal](#racket-minimal)                                                                    | <!-- {~v_racket_minimal:"{{ v.racket_minimal }}"} -->9.4<!-- {/v_racket_minimal} -->                                 | linux, macos               | Racket programming language (minimal distribution, pre-built)                           |
| [rive-cli](#rive-cli)                                                                                | <!-- {~v_rive_cli:"{{ v.rive_cli }}"} -->1.16.0<!-- {/v_rive_cli} -->                                                | linux (x64), macos (arm64) | Build Rive animation projects from source (with offline docs and samples)               |
| [sbpf-linker](#sbpf-linker)                                                                          | <!-- {~v_sbpf_linker:"{{ v.sbpf_linker }}"} -->0.3.0<!-- {/v_sbpf_linker} -->                                        | linux, macos               | Upstream BPF linker for SBPF V0/V3 programs                                             |
| [monosecret](#monosecret)                                                                            | <!-- {~v_monosecret:"{{ v.monosecret }}"} -->0.5.5<!-- {/v_monosecret} -->                                           | linux, macos               | Declarative secrets, every environment, any provider                                    |
| [solana](#agave)                                                                                     | <!-- {~v_solana:"{{ v.agave_4_5 }}"} -->4.5.0-rc.1<!-- {/v_solana} -->                                               | linux (x64), macos (arm64) | Alias for agave-4_5 (Solana validator client and CLI for the default track)             |
| [solana-verify](#solana-verify)                                                                      | <!-- {~v_solana_verify:"{{ v.solana_verify }}"} -->0.6.2<!-- {/v_solana_verify} -->                                  | linux (x64), macos (arm64) | CLI tool for building verifiable Solana programs                                        |
| [serverpod](#serverpod_cli), [serverpod-cli](#serverpod_cli), [serverpod_cli](#serverpod_cli)        | <!-- {~v_serverpod:"{{ v.serverpod_cli_4 }}"} -->4.2.0<!-- {/v_serverpod} -->                                        | linux, macos               | Command line tools for Serverpod (default 4.x track)                                    |
| [serverpod_cli-3](#serverpod_cli)                                                                    | <!-- {~v_serverpod_cli_3:"{{ v.serverpod_cli_3 }}"} -->3.4.14<!-- {/v_serverpod_cli_3} -->                           | linux, macos               | Serverpod CLI 3.x track                                                                 |
| [serverpod_cli-4](#serverpod_cli)                                                                    | <!-- {~v_serverpod_cli_4:"{{ v.serverpod_cli_4 }}"} -->4.2.0<!-- {/v_serverpod_cli_4} -->                            | linux, macos               | Serverpod CLI 4.x track (default aliases resolve here)                                  |
| [steam](#steam)                                                                                      | <!-- {~v_steam:"{{ v.steam }}"} -->4.0<!-- {/v_steam} -->                                                            | macos                      | Steam video game digital distribution service                                           |
| [surfpool](#surfpool)                                                                                | <!-- {~v_surfpool:"{{ v.surfpool }}"} -->1.12.0<!-- {/v_surfpool} -->                                                | linux (x64), macos         | A drop-in replacement for solana-test-validator with mainnet state simulation           |
| [swift-format](#swift-format)                                                                        | <!-- {~v_swift_format:"{{ v.swift_format }}"} -->604.0.0<!-- {/v_swift_format} -->                                   | linux, macos               | Format and lint Swift source code without compiling a Swift toolchain                   |
| [t3code](#t3code)                                                                                    | <!-- {~v_t3code:"{{ v.t3code }}"} -->0.1.18<!-- {/v_t3code} -->                                                      | linux, macos (arm64)       | Control surface for the coding agents running on your machine                           |
| [t3code-nightly](#t3code)                                                                            | <!-- {~v_t3code_nightly:"{{ v.t3code_nightly }}"} -->0.1.19-nightly.20261230.7005<!-- {/v_t3code_nightly} -->        | linux, macos (arm64)       | T3 Code nightly channel (pre-release builds)                                            |
| [wait-for-them](#wait-for-them)                                                                      | <!-- {~v_wait_for_them:"{{ v.wait_for_them }}"} -->0.5.1<!-- {/v_wait_for_them} -->                                  | linux (x64), macos (x64)   | Wait for TCP/HTTP endpoints to be ready before proceeding                               |
| [zoom](#zoom)                                                                                        | <!-- {~v_zoom:"{{ v.zoom }}"} -->7.3.0.93366<!-- {/v_zoom} -->                                                       | macos                      | Zoom video conferencing client                                                          |

## usage

### run a package directly

```bash
nix run github:ifiokjr/nixpkgs#knope
nix run github:ifiokjr/nixpkgs#mdt
nix run github:ifiokjr/nixpkgs#monochange
nix run github:ifiokjr/nixpkgs#monostyle
nix run github:ifiokjr/nixpkgs#pnpm-standalone
nix run github:ifiokjr/nixpkgs#codex-cli
nix run github:ifiokjr/nixpkgs#deno
nix run github:ifiokjr/nixpkgs#godot
nix run github:ifiokjr/nixpkgs#ollama
nix run github:ifiokjr/nixpkgs#herdr
nix run github:ifiokjr/nixpkgs#ironclaw
nix run github:ifiokjr/nixpkgs#op
nix run github:ifiokjr/nixpkgs#pnpm
nix run github:ifiokjr/nixpkgs#surfpool
nix run github:ifiokjr/nixpkgs#t3code
nix run github:ifiokjr/nixpkgs#monosecret
```

### add to your flake

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    ifiokjr-nixpkgs.url = "github:ifiokjr/nixpkgs";
  };

  outputs = { self, nixpkgs, ifiokjr-nixpkgs, ... }:
    let
      system = "aarch64-darwin"; # or "x86_64-linux", etc.
      pkgs = nixpkgs.legacyPackages.${system};
      extra = ifiokjr-nixpkgs.packages.${system};
    in
    {
      # Use individual packages
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          extra.knope
          extra.mdt
          extra.monochange
          extra.monostyle
          extra.pnpm-standalone
          extra.codex-cli
          extra.herdr
          extra.ironclaw
          extra.op
          extra.pnpm
          extra.t3code
          extra.monosecret
        ];
      };
    };
}
```

### use the overlay

The overlay adds all packages into your nixpkgs set so you can reference them as `pkgs.<name>`.

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    ifiokjr-nixpkgs.url = "github:ifiokjr/nixpkgs";
  };

  outputs = { self, nixpkgs, ifiokjr-nixpkgs, ... }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ ifiokjr-nixpkgs.overlays.default ];
      };
    in
    {
      # All packages are now available as pkgs.<name>
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.knope
          pkgs.mdt
          pkgs.monochange
          pkgs.monostyle
          pkgs.pnpm-standalone
          pkgs.herdr
          pkgs.ironclaw
          pkgs.op
          pkgs.pnpm
          pkgs.t3code
          pkgs.monosecret
        ];
      };
    };
}
```

### add to devenv

In your `devenv.yaml`, add the flake as an input:

```yaml
inputs:
  ifiokjr-nixpkgs:
    url: github:ifiokjr/nixpkgs
```

Then use it in `devenv.nix`:

```nix
{ pkgs, inputs, ... }:

let
  extra = inputs.ifiokjr-nixpkgs.packages.${pkgs.stdenv.system};
in
{
  packages = [
    extra.knope
    extra.mdt
    extra.monochange
    extra.monostyle
    extra.pnpm-standalone
    extra.herdr
    extra.ironclaw
    extra.op
    extra.pnpm
    extra.t3code
    extra.monosecret
  ];
}
```

### add to nix-darwin

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    darwin.url = "github:LnL7/nix-darwin";
    ifiokjr-nixpkgs.url = "github:ifiokjr/nixpkgs";
  };

  outputs = { self, nixpkgs, darwin, ifiokjr-nixpkgs, ... }:
    let
      system = "aarch64-darwin";
      extra = ifiokjr-nixpkgs.packages.${system};
    in
    {
      darwinConfigurations.default = darwin.lib.darwinSystem {
        inherit system;
        modules = [
          {
            environment.systemPackages = [
              extra.gpg-suite
              extra.nordvpn
              extra.steam
              extra.zoom
              extra.knope
              extra.codex-cli
              extra.herdr
              extra.ironclaw
                  extra.op
              extra.pnpm
              extra.t3code
              extra.monosecret
            ];
          }
        ];
      };
    };
}
```

### add to home-manager

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager";
    ifiokjr-nixpkgs.url = "github:ifiokjr/nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ifiokjr-nixpkgs, ... }:
    let
      system = "x86_64-linux";
      extra = ifiokjr-nixpkgs.packages.${system};
    in
    {
      homeConfigurations.user = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [
          {
            home.packages = [
              extra.knope
              extra.mdt
              extra.pnpm-standalone
              extra.codex-cli
              extra.racket-minimal
              extra.herdr
              extra.ironclaw
                  extra.op
              extra.pnpm
              extra.t3code
              extra.monosecret
            ];
          }
        ];
      };
    };
}
```

## pinning

`main` moves every day: a scheduled job bumps `flake.lock` and package versions each morning, so an unpinned `github:ifiokjr/nixpkgs` ref re-evaluates against a moving nixpkgs on every use. Two stable ways to pin:

- **Release tag** (recommended): a lightweight `release/<date>` tag is cut from `main` every Monday, so the pin still moves forward weekly:

  ```nix
  inputs.ifiokjr-nixpkgs.url = "github:ifiokjr/nixpkgs/release/2026-11-02";
  ```

  Browse [the tags](https://github.com/ifiokjr/nixpkgs/tags) for the latest.

- **Exact commit**: pin any commit rev for a fully frozen input.

Note that nixpkgs unstable dropped `x86_64-darwin` in the 26.11 cycle, so this flake exposes `aarch64-darwin`, `aarch64-linux`, and `x86_64-linux` only; Intel macOS is not buildable against the pinned nixpkgs.

## binary cache

First use of a source-built package (dylint, racket-minimal, the Dart CLIs) otherwise means a full compile. Two ways to get cache hits instead:

- **FlakeHub** (zero setup): this flake is published to [FlakeHub](https://flakehub.com/flake/ifiokjr/nixpkgs) on every push to `main`, and builds from CI land in FlakeHub Cache. Consume the flake as `flake:ifiokjr/nixpkgs/<version>` with Determinate Nix and the cache is used automatically.
- **Cachix** (works for `github:` refs): CI pushes every built package to the public `ifiokjr-nixpkgs` Cachix cache whenever the `CACHIX_SIGNING_KEY` secret is configured. One-time setup: create the cache at <https://app.cachix.org>, then add the signing key as the `CACHIX_SIGNING_KEY` repository secret. Once it exists, add the cache to your substituters, e.g. in the flake:

  ```nix
  nixConfig = {
    extra-substituters = [ "https://ifiokjr-nixpkgs.cachix.org" ];
    extra-trusted-public-keys = [ "ifiokjr-nixpkgs.cachix.org-1:<public key from the cachix page>" ];
  };
  ```

## release mirror

Some packages fetch prebuilt release artifacts whose hosts go down between releases (a GitHub release-CDN outage on 2026-11-08 broke every ollama fetch at once; `releases.rive.app` has had its own bad days). The mirrored sources in [mirror.json](mirror.json) are fetched from this repository's GitHub releases instead: the daily update workflow downloads each upstream release asset, verifies it against upstream's own checksums (or the asset digest GitHub records), attests it with this repository's build provenance (`gh attestation verify <asset> -R ifiokjr/nixpkgs`), and publishes it at tag `mirror/<name>/<upstream-tag>` with a `.sha256` sidecar per asset. The updater refuses to pin a version whose mirror release does not exist, so a bump never references bytes the mirror cannot serve — an upstream outage costs a delayed bump, not a broken rebuild. Everything is also copied to a Backblaze B2 bucket (the `B2_BUCKET` variable plus `B2_KEY_ID` / `B2_APPLICATION_KEY` secrets) as an off-GitHub backup copy.

Mirrored today: ollama, agave (every stable track) and its platform-tools SDK, rive-cli. Adding a source is a `mirror.json` entry plus a fetch URL that points at the mirror — see `packages/ollama/package.nix`.

## package details

### agave

Solana validator client and CLI toolchain by Anza. Pre-built binary from GitHub releases.

- **Binary:** `solana`
- **License:** Apache-2.0
- **Source:** <https://github.com/anza-xyz/agave>
- **Tracks:**
  - `agave` (default = `agave-4_5`, aliases: `agave_4`, `solana`)
  - `agave-4_5` (newest track)
  - `agave-4_4`
  - `agave-4_3`
  - `agave-4_2`
  - `agave-4_1`
  - `agave-4_0`
  - `agave-3_1`
  - `agave-3_0`
  - `agave-2_3`
  - `agave-2_2`
  - `agave-2_1`
  - `agave-2_0`

Examples:

```bash
nix run github:ifiokjr/nixpkgs#agave -- --version
nix run github:ifiokjr/nixpkgs#agave_4 -- --version
nix run github:ifiokjr/nixpkgs#agave-4_5 -- --version
nix run github:ifiokjr/nixpkgs#agave-3_0 -- --version
nix run github:ifiokjr/nixpkgs#agave-2_1 -- --version
```

`agave-4_5` is v4.5.0-rc.1, the newest 4.5 release Anza has published. There is no stable 4.5.0 yet. That release no longer includes an Intel macOS tarball or `cargo-build-sbf` (install that tool from [anza-xyz/cargo-build-sbf](https://github.com/anza-xyz/cargo-build-sbf)), so this track does not bundle platform-tools and is not published to the release mirror.

### antigravity-cli

Google Antigravity CLI (`agy`) for AI-assisted coding directly from the terminal. Pre-built native binary fetched from Google's official release manifests (matching `https://antigravity.google/cli/install.sh`).

- **Binary:** `agy`
- **License:** Unfree
- **Homepage:** <https://antigravity.google/docs/cli/reference>

### cargo-clean-all

Recursively clean Cargo projects in a directory based on filters like project age, target size, ignored paths, and interactive selection. Built from source using `rustPlatform.buildRustPackage`.

- **Binary:** `cargo-clean-all`
- **License:** MIT
- **Source:** <https://github.com/dnlmlr/cargo-clean-all>

### cargo-interactive-update

A cargo extension to update direct dependencies interactively. Built from source using `rustPlatform.buildRustPackage`.

- **Binary:** `cargo-interactive-update`
- **License:** MIT
- **Source:** <https://github.com/benjeau/cargo-interactive-update>

### codex-cli

OpenAI Codex CLI for AI-assisted coding directly from the terminal. Pre-built binary from GitHub releases.

- **Binary:** `codex`
- **License:** Apache-2.0
- **Source:** <https://github.com/openai/codex>

### deno

A modern runtime for JavaScript and TypeScript. Installs the official pre-built binary from Deno GitHub releases instead of building from Rust source.

- **Binary:** `deno`
- **License:** MIT
- **Source:** <https://github.com/denoland/deno>
- **Homepage:** <https://deno.com/>

### devenv

Fast, declarative, reproducible, and composable developer environments. Pre-built binary packaged from upstream's `devenv-static-unwrapped` flake output so updating stays fast instead of recompiling Nix's C/C++ libraries and Rust workspace.

Upstream publishes no release tarballs on GitHub releases, so [`build-devenv-prebuilt.yml`](.github/workflows/build-devenv-prebuilt.yml) fetches each version's static build (using `devenv.cachix.org` when cached) and attaches the archives to this repo's `prebuilt/devenv/<version>` release. `scripts/update` triggers the workflow when upstream tags a new version, and the workflow rewrites the package's version and hashes once the release exists.

- **Binary:** `devenv`
- **License:** Apache-2.0
- **Source:** <https://github.com/cachix/devenv>
- **Homepage:** <https://devenv.sh/>

### dylint

Dylint tools for running Rust lints and building Dylint libraries. Built from source using `rustPlatform.buildRustPackage`.

- **Binary:** `cargo-dylint`, `dylint-link`
- **License:** Apache-2.0 OR MIT
- **Source:** <https://github.com/trailofbits/dylint>

### godot

Free and open-source 2D and 3D game engine. Installs pre-built editor binaries from GitHub releases and provides a `godot` launcher for `nix run`.

- **Binary:** `godot`
- **License:** MIT
- **Source:** <https://github.com/godotengine/godot>
- **Homepage:** <https://godotengine.org/>

### gpg-suite

GPG Suite for macOS providing encryption, signing, and key management. Includes GPG Keychain, GPG Mail, and other tools.

- **License:** GPL-3.0
- **Source:** <https://gpgtools.org/>

### herdr

Terminal agent multiplexer for running and switching between coding agents in tmux sessions. Installs the upstream pre-built release binary.

- **Binary:** `herdr`
- **License:** AGPL-3.0-only
- **Source:** <https://github.com/ogulcancelik/herdr>

### ironclaw

Agent OS focused on privacy, security, and extensibility for NEAR AI workflows. Installs pre-built release binaries.

- **Binary:** `ironclaw`
- **License:** Apache-2.0, MIT
- **Source:** <https://github.com/nearai/ironclaw>

### kani

Bit-precise model checker for Rust. Installs the official upstream release bundle and provides both `kani` and `cargo-kani` commands.

- **Binary:** `kani`, `cargo-kani`
- **License:** Apache-2.0, MIT
- **Source:** <https://github.com/model-checking/kani>
- **Homepage:** <https://model-checking.github.io/kani/>

### knope

A developer workflow automation tool. Automates changelogs, releases, and versioning based on conventional commits. Built from source using `rustPlatform.buildRustPackage`.

- **Binary:** `knope`
- **License:** MIT
- **Source:** <https://github.com/knope-dev/knope>
- **Homepage:** <https://knope.tech>

### mbx

Shared build cache for Rust projects that reuses Cargo builds across worktrees. Pre-built binary from GitHub releases.

The package also ships a `cargo` shim under `libexec/mbx` that routes Cargo invocations through mbx so their builds are cached. It is deliberately kept out of `bin/` so installing the package does not shadow Cargo; add `$out/libexec/mbx` to `PATH` in projects that want Cargo calls wrapped.

- **Binary:** `mbx`
- **License:** MIT
- **Source:** <https://github.com/jdx/mr-boxington>

### mdt

CLI tool that updates markdown content anywhere using comments as template tags. Pre-built binary from GitHub releases.

- **Binary:** `mdt`
- **License:** Unlicense
- **Source:** <https://github.com/ifiokjr/mdt>

### melos

Tool for managing Dart and Flutter monorepos with multiple packages. Bootstraps package workspaces, runs scripts across packages, and coordinates versioning and changelogs. Built from source using `buildDartApplication`. `melos` tracks the latest 8.x release, with `melos_8`, `melos_7`, and `melos_6` available as pinned major-version tracks.

- **Binary:** `melos`
- **Packages:** `melos` (default = `melos_8`, alias: `melos-cli`), `melos_8`, `melos_7`, `melos_6`
- **License:** Apache-2.0
- **Source:** <https://github.com/invertase/melos>
- **Homepage:** <https://melos.invertase.dev/>

Examples:

```bash
nix run github:ifiokjr/nixpkgs#melos -- --version
nix run github:ifiokjr/nixpkgs#melos_7 -- --version
```

### monochange

Manage versions and releases for your multiplatform, multilanguage monorepo. Pre-built binary from GitHub releases.

- **Binary:** `monochange`, `mc`
- **License:** Unlicense
- **Source:** <https://github.com/ifiokjr/monochange>
- **Homepage:** <https://ifiokjr.github.io/monochange/>

### monostyle

Scores the complexity and readability of a codebase, a file, or a function out of 100, tracing every point lost to a named rule with an explanation and a suggested fix. Installs the pre-built release binary from GitHub releases, statically linked on Linux.

```bash
nix run github:ifiokjr/nixpkgs#monostyle -- check
nix run github:ifiokjr/nixpkgs#monostyle -- rules
```

- **Binary:** `monostyle`
- **License:** Unlicense
- **Source:** <https://github.com/ifiokjr/monostyle>

### nordvpn

NordVPN macOS client. Installs the `.app` bundle from the official PKG.

- **License:** Proprietary
- **Source:** <https://nordvpn.com/>

### ollama

Ollama for running local LLMs. On macOS this installs `Ollama.app` plus the bundled `ollama` CLI. On Linux it installs the official upstream release bundle and provides `ollama` plus an `ollama-app` launcher alias for `nix run` and desktop-style usage.

- **Binary:** `ollama`, `ollama-app`
- **License:** MIT
- **Source:** <https://github.com/ollama/ollama>
- **Homepage:** <https://ollama.com/>

### op

1Password CLI beta channel, packaged for access to beta-only `op environment` support. Installs the official upstream pre-built binary.

- **Binary:** `op`
- **License:** Proprietary
- **Source:** <https://developer.1password.com/docs/cli/>

### openbudget

[OpenBudget](https://openbudget.fun) for envelope budgeting, books and tax preparation. Both packages install the files from its GitHub releases:

- `openbudget` is the command: static binaries on Linux, and the signed and notarized binary on macOS.
- `openbudget-app` is the desktop app. On Linux it runs on GTK 4 from nixpkgs and adds a menu entry. On macOS it installs the signed and notarized `OpenBudget.app` unchanged, for Apple silicon Macs only.

On a Linux desktop with no accessibility service, GTK 4 crashes when the app speaks to a screen reader. NixOS already sets `GTK_A11Y=none` there; on other systems, set it yourself before you start the app.

The app comes with its own copy of the command, so `openbudget-app` alone gives you both. You can also install both packages together: the command from `openbudget` is then the one on your `PATH`.

Nix does not run on Windows, so there is no Windows package here. Get the Windows files from the [releases page](https://github.com/openbudgetfun/openbudget/releases/latest).

```bash
nix run github:ifiokjr/nixpkgs#openbudget -- --help
nix run github:ifiokjr/nixpkgs#openbudget-app
```

- **Binary:** `openbudget`, `openbudget-app`
- **License:** Apache-2.0
- **Source:** <https://github.com/openbudgetfun/openbudget>
- **Homepage:** <https://openbudget.fun>

### pina

CLI for Pina, a performant Solana smart contract framework. Built from source using `rustPlatform.buildRustPackage`.

- **Binary:** `pina`
- **License:** Apache-2.0
- **Source:** <https://github.com/pina-rs/pina>
- **Homepage:** <https://pina.rs>

### pnpm

Standalone pnpm binary with no Node.js dependency. Downloaded directly from GitHub releases. `pnpm` defaults to `pnpm_12`, the latest v12 release track, while `pnpm-12`, `pnpm-11`, and `pnpm-10` are explicit versioned tracks. `pnpm-standalone` is kept as a compatibility alias for the latest track. The wrapper sets mutable state defaults for PNPM-managed Node and package stores without writing to the Nix store. Includes `pnpm-activate-env` to read `useNodeVersion` from `pnpm-workspace.yaml`, install that Node.js version with the appropriate pnpm runtime/env command, and emit PATH export commands.

- **Binary:** `pnpm`, `pnpm-activate-env`
- **Packages:** `pnpm`, `pnpm_12`, `pnpm-12`, `pnpm-11`, `pnpm-10`, `pnpm-standalone`
- **Activate workspace Node version:** `eval "$(pnpm-activate-env)"`
- **Mutable state defaults:** sets `PNPM_HOME` when unset (`$XDG_DATA_HOME/pnpm`, `~/Library/pnpm` on macOS, or `~/.local/share/pnpm` on Linux)
- **Store location:** PNPM stores packages and managed Node runtimes under `PNPM_HOME` (for example, `PNPM_HOME/store` and `PNPM_HOME/bin` on v11)
- **Runtime support:** v11 uses `pnpm runtime set node`; v10 uses `pnpm env add --global`
- **License:** MIT
- **Source:** <https://github.com/pnpm/pnpm>
- **Homepage:** <https://pnpm.io/>

Bash auto-activate example (`~/.bashrc`):

```bash
pnpm_auto_activate() {
  eval "$(pnpm-activate-env 2>/dev/null || true)"
}

PROMPT_COMMAND="pnpm_auto_activate${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
pnpm_auto_activate
```

Zsh auto-activate example (`~/.zshrc`):

```zsh
autoload -U add-zsh-hook
pnpm_auto_activate() {
  eval "$(pnpm-activate-env 2>/dev/null || true)"
}

add-zsh-hook chpwd pnpm_auto_activate
pnpm_auto_activate
```

Nushell auto-activate example (`config.nu`):

```nu
def --env pnpm_auto_activate [] {
  let res = (^pnpm-activate-env | complete)

  if $res.exit_code != 0 { return }
  if ($res.stdout | str trim) == "" { return }

  let first = ($res.stdout | lines | first | default "")
  let node_bin = (
    $first
    | parse "__pnpm_activate_node_bin='{bin}'"
    | get 0.bin?
    | default ""
  )

  if $node_bin == "" { return }

  if ($env.PATH | any {|p| $p == $node_bin }) == false {
    $env.PATH = ($env.PATH | prepend $node_bin)
  }
}

$env.config.hooks.env_change.PWD = (
  $env.config.hooks.env_change.PWD?
  | default []
  | append { |before, after| pnpm_auto_activate }
)

pnpm_auto_activate
```

### racket-minimal

Minimal Racket distribution using official pre-built binaries. The upstream `racket-minimal` fails to build from source on macOS due to Nix sandbox restrictions on `AC_RUN_IFELSE` checks.

- **Binary:** `racket`, `raco`
- **License:** Apache-2.0, MIT
- **Source:** <https://racket-lang.org/>

### rive-cli

The Rive CLI turns a directory of Luau scripts, WGSL shaders, RML markup, images, and fonts into a `.riv` runtime file and an editable `.rev`. Installs the vendor release tarball with its bundled documentation and sample projects, reachable offline through `rive docs` and `rive samples`.

Upstream ships only a macOS Apple Silicon and a Linux x86_64 build. Signing in is required only for `--publish` and `--rev`; builds, tests, and documentation work signed out and offline. The macOS binary is signed with a JIT entitlement, so it is installed unstripped.

```bash
nix run github:ifiokjr/nixpkgs#rive-cli -- create myproject
nix run github:ifiokjr/nixpkgs#rive-cli -- myproject --once
nix run github:ifiokjr/nixpkgs#rive-cli -- docs
```

- **Binary:** `rive`
- **License:** Proprietary (vendor binary, no published terms)
- **Source:** <https://rive.app/docs/cli/getting-started>

### sbpf-linker

Upstream BPF linker for SBPF V0/V3 programs. Installs the upstream release binary, which statically links LLVM 23 and needs no runtime LLVM installation.

- **Binary:** `sbpf-linker`
- **License:** MIT
- **Source:** <https://github.com/blueshift-gg/sbpf-linker>

### monosecret

Declarative secrets tooling for every environment and any provider. Built from the latest `ifiokjr/monosecret` release tag with keyring support enabled on Linux.

- **Binary:** `monosecret`
- **License:** Apache-2.0
- **Source:** <https://github.com/ifiokjr/monosecret>
- **Homepage:** <https://ifiokjr.github.io/monosecret>

### solana-verify

CLI tool for building verifiable Solana programs. Installs the upstream `solana-verify` binary from GitHub releases.

- **Binary:** `solana-verify`
- **License:** MIT
- **Source:** <https://github.com/solana-foundation/solana-verifiable-build>

### steam

Steam video game digital distribution service for macOS.

- **License:** Proprietary
- **Source:** <https://store.steampowered.com/>

### surfpool

A drop-in replacement for solana-test-validator with mainnet state simulation. Pre-built binary from GitHub releases.

- **Binary:** `surfpool`
- **License:** Apache-2.0
- **Source:** <https://github.com/txtx/surfpool>

### swift-format

Formatter and linter for Swift source code. Pre-built binary, so installing it never compiles a Swift toolchain: nixpkgs builds `swift-format` on top of `swiftc` from source, and when that compiler is missing from cache.nixos.org every consumer builds it locally (over half an hour on a GitHub runner).

Upstream publishes no binaries, so [`build-swift-prebuilt.yml`](.github/workflows/build-swift-prebuilt.yml) builds each version once with the official Swift toolchain and attaches the archives to this repo's `prebuilt/swift-format/<version>` release. The Linux binaries link the Swift runtime and Foundation statically; the macOS binaries use the Swift runtime that ships with the OS. `scripts/update` triggers the workflow when upstream tags a new version, and the workflow rewrites the package's version and hashes once the release exists.

- **Binary:** `swift-format`
- **License:** Apache-2.0
- **Source:** <https://github.com/swiftlang/swift-format>

### t3code

Runs a local server that drives the coding agents already installed on your machine (Claude Code, Codex, Cursor, Grok Build, OpenCode and Antigravity), then serves a local web app plus a pairing endpoint for its mobile and desktop clients. Installs the self-contained upstream CLI archive, which bundles the server, web client and native addons.

At least one supported provider has to be installed and authenticated before use. The bundled binary locates its runtime files relative to itself, so `bin/t3` is a symlink into `libexec/t3` — do not copy it out of the store path.

```bash
nix run github:ifiokjr/nixpkgs#t3code
```

- **Binary:** `t3`
- **License:** MIT
- **Source:** <https://github.com/pingdotgg/t3code>
- **Homepage:** <https://t3.codes>
- **Channels:**
  - `t3code` (latest stable release)
  - `t3code-nightly` (nightly pre-releases)

### wait-for-them

Wait until all provided host:port TCP pairs are opened or HTTP/HTTPS URLs return status 200. Useful in docker-compose setups and scripts to wait for dependent services. Pre-built binary from GitHub releases.

- **Binary:** `wait-for-them`
- **License:** GPL-3.0
- **Source:** <https://github.com/shenek/wait-for-them>

### zoom

Zoom video conferencing client for macOS.

- **License:** Proprietary
- **Source:** <https://zoom.us/>

## updating packages

Run the repo updater to check every package for new upstream releases and refresh all hashes:

```bash
# Preview updates without changing files
./scripts/update --dry-run

# Apply updates in-place
./scripts/update
```

The script updates:

- GitHub release packages (version + platform hashes, including `herdr`, `ironclaw`, `monostyle`, `op`, `openbudget`, `openbudget-app`, `pnpm`, `sbpf-linker`, and `t3code`/`t3code-nightly`)
- Vendor-manifest packages (`rive-cli`, read from `releases.rive.app/cli/latest/manifest.json`)
- Homebrew-cask packages (`gpg-suite`, `nordvpn`, `zoom`)
- Rolling URL packages (`steam`)
- Rust packages built from source (`cargo-clean-all`, `cargo-interactive-update`, `dylint`, `knope`, `pina`, `monosecret`)

### binary packages (pre-built)

For packages that use pre-built binaries (`fetchurl`), update the version and set the hash to `lib.fakeHash` (or `lib.fakeSha256`):

1. Change the `version` string in `packages/<name>/package.nix`
2. Set hash values to `lib.fakeHash`
3. Run `nix build .#<name>` - Nix will show the correct hash in the error
4. Replace `lib.fakeHash` with the correct hash
5. Build again to verify: `nix build .#<name>`

### rust packages (built from source)

Rust packages in this repo use one of two patterns:

- `cargoHash`: update both the source hash and the cargo hash
- `cargoLock`: update the source hash and keep `Cargo.lock` in sync with upstream

For `cargoHash` packages:

1. Change the `version` string
2. Set both `hash` and `cargoHash` to `lib.fakeHash`
3. Run `nix build .#<name>` - first error gives the source hash
4. Replace the source `hash`, build again - second error gives the cargo hash
5. Replace `cargoHash`, build again to verify

For `cargoLock` packages:

1. Change the `version` string
2. Set `hash` to `lib.fakeHash`
3. Run `nix build .#<name>` - Nix will show the correct source hash
4. Replace `hash`, then build again to verify

## license

Each package retains its own license. See individual `package.nix` files for details.
