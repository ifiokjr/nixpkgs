{
  description = "Additional Nix packages not yet available in nixpkgs";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      systems = [
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-linux"
      ];

      # Nests each per-system result under its top-level attribute name,
      # i.e. `{ packages = ...; }` becomes `packages.<system> = ...`, the
      # same shape flake-utils.lib.eachSystem produces.
      eachSystem =
        f:
        builtins.foldl' (
          acc: system:
          builtins.mapAttrs (name: value: acc.${name} or { } // { ${system} = value; }) (f system)
        ) { } systems;

      # Single source of truth for the package set, shared by overlays.default
      # and packages.<system>. `self` is the attribute set aliases resolve
      # through: the overlay passes `final`, so a later overlay overriding a
      # package also redirects its aliases; the packages output passes the set
      # itself.
      packageSet = pkgs: self: {
        agave-2_0 = pkgs.callPackage ./packages/agave-2_0/package.nix { };
        agave-2_1 = pkgs.callPackage ./packages/agave-2_1/package.nix { };
        agave-2_2 = pkgs.callPackage ./packages/agave-2_2/package.nix { };
        agave-2_3 = pkgs.callPackage ./packages/agave-2_3/package.nix { };
        agave-3_0 = pkgs.callPackage ./packages/agave-3_0/package.nix { };
        agave-3_1 = pkgs.callPackage ./packages/agave-3_1/package.nix { };
        agave-4_0 = pkgs.callPackage ./packages/agave-4_0/package.nix { };
        agave-4_1 = pkgs.callPackage ./packages/agave-4_1/package.nix { };
        agave-4_2 = pkgs.callPackage ./packages/agave-4_2/package.nix { };
        agave-4_3 = pkgs.callPackage ./packages/agave-4_3/package.nix { };
        agave-4_4 = pkgs.callPackage ./packages/agave-4_4/package.nix { };
        agave-4_5 = pkgs.callPackage ./packages/agave-4_5/package.nix { };
        agave-5_0 = pkgs.callPackage ./packages/agave-5_0/package.nix { };
        # Newest 4.x track. Tracks stay addressable as agave-<major>_<minor>
        # (agave-4_5); agave_4 is the major alias and follows that track.
        # 5.x is opt-in only via agave-5_0 / agave-5 / agave_5.
        agave_4 = self.agave-4_5;
        agave-5 = self.agave-5_0;
        agave_5 = self.agave-5_0;
        agave = self.agave-4_5;
        solana = self.agave;
        antigravity-cli = pkgs.callPackage ./packages/antigravity-cli/package.nix { };
        agy = self.antigravity-cli;
        cargo-clean-all = pkgs.callPackage ./packages/cargo-clean-all/package.nix { };
        cargo-interactive-update = pkgs.callPackage ./packages/cargo-interactive-update/package.nix { };
        ccase = pkgs.callPackage ./packages/ccase/package.nix { };
        codex-cli = pkgs.callPackage ./packages/codex-cli/package.nix { };
        dapp-store = pkgs.callPackage ./packages/dapp-store/package.nix { };
        deno = pkgs.callPackage ./packages/deno/package.nix { };
        devenv = pkgs.callPackage ./packages/devenv/package.nix { };
        dotnet-sdk = pkgs.callPackage ./packages/dotnet-sdk/package.nix { };
        dylint = pkgs.callPackage ./packages/dylint/package.nix { };
        flutter_launcher_icons = pkgs.callPackage ./packages/flutter_launcher_icons/package.nix { };
        flutter-launcher-icons = self.flutter_launcher_icons;
        flutter_native_splash = pkgs.callPackage ./packages/flutter_native_splash/package.nix { };
        flutter-native-splash = self.flutter_native_splash;
        godot = pkgs.callPackage ./packages/godot/package.nix { };
        gpg-suite = pkgs.callPackage ./packages/gpg-suite/package.nix { };
        herdr = pkgs.callPackage ./packages/herdr/package.nix { };
        ironclaw = pkgs.callPackage ./packages/ironclaw/package.nix { };
        kani = pkgs.callPackage ./packages/kani/package.nix { };
        knope = pkgs.callPackage ./packages/knope/package.nix { };
        leptos-aria = pkgs.callPackage ./packages/leptos-aria/package.nix { };
        leptoskit = pkgs.callPackage ./packages/leptoskit/package.nix { };
        mbx = pkgs.callPackage ./packages/mbx/package.nix { };
        mdt = pkgs.callPackage ./packages/mdt/package.nix { };
        melos_6 = pkgs.callPackage ./packages/melos_6/package.nix { };
        melos_7 = pkgs.callPackage ./packages/melos_7/package.nix { };
        melos_8 = pkgs.callPackage ./packages/melos_8/package.nix { };
        melos = self.melos_8;
        melos-cli = self.melos;
        monochange = pkgs.callPackage ./packages/monochange/package.nix { };
        monosecret = pkgs.callPackage ./packages/monosecret/package.nix { };
        monostyle = pkgs.callPackage ./packages/monostyle/package.nix { };
        nordvpn = pkgs.callPackage ./packages/nordvpn/package.nix { };
        ollama = pkgs.callPackage ./packages/ollama/package.nix { };
        op = pkgs.callPackage ./packages/op/package.nix { };
        openbudget = pkgs.callPackage ./packages/openbudget/package.nix { };
        openbudget-app = pkgs.callPackage ./packages/openbudget-app/package.nix { };
        patrol_cli = pkgs.callPackage ./packages/patrol_cli/package.nix { };
        patrol = self.patrol_cli;
        patrol-cli = self.patrol_cli;
        pina = pkgs.callPackage ./packages/pina/package.nix { };
        pina-amm = pkgs.callPackage ./packages/pina-amm/package.nix { };
        pina-curve = pkgs.callPackage ./packages/pina-curve/package.nix { };
        pnpm-10 = pkgs.callPackage ./packages/pnpm-10/package.nix { };
        pnpm-11 = pkgs.callPackage ./packages/pnpm-11/package.nix { };
        pnpm-12 = pkgs.callPackage ./packages/pnpm/package.nix { };
        pnpm_10 = self.pnpm-10;
        pnpm_11 = self.pnpm-11;
        pnpm_12 = self.pnpm-12;
        pnpm = self.pnpm_12;
        pnpm-standalone = pkgs.callPackage ./packages/pnpm-standalone/package.nix {
          pnpm = self.pnpm;
        };
        racket-minimal = pkgs.callPackage ./packages/racket-minimal/package.nix { };
        rive-cli = pkgs.callPackage ./packages/rive-cli/package.nix { };
        sbpf-linker = pkgs.callPackage ./packages/sbpf-linker/package.nix { };
        sculta = pkgs.callPackage ./packages/sculta/package.nix { };
        simbox = pkgs.callPackage ./packages/simbox/package.nix { };
        serverpod_cli-3 = pkgs.callPackage ./packages/serverpod_cli-3/package.nix { };
        serverpod_cli-4 = pkgs.callPackage ./packages/serverpod_cli-4/package.nix { };
        serverpod = self.serverpod_cli-4;
        serverpod-cli = self.serverpod_cli-4;
        serverpod_cli = self.serverpod_cli-4;
        solana-kit-publisher = pkgs.callPackage ./packages/solana-kit-publisher/package.nix { };
        solana-verify = pkgs.callPackage ./packages/solana-verify/package.nix { };
        steam = pkgs.callPackage ./packages/steam/package.nix { };
        surfpool = pkgs.callPackage ./packages/surfpool/package.nix { };
        swift-format = pkgs.callPackage ./packages/swift-format/package.nix { };
        t3code = pkgs.callPackage ./packages/t3code/package.nix { };
        t3code-nightly = pkgs.callPackage ./packages/t3code-nightly/package.nix { };
        t3code-app-nightly = pkgs.callPackage ./packages/t3code-app-nightly/package.nix { };
        vork = pkgs.callPackage ./packages/vork/package.nix { };
        wait-for-them = pkgs.callPackage ./packages/wait-for-them/package.nix { };
        zed = pkgs.callPackage ./packages/zed/package.nix { };
        zed-preview = pkgs.callPackage ./packages/zed-preview/package.nix { };
        zoom = pkgs.callPackage ./packages/zoom/package.nix { };
      };
    in
    {
      overlays.default = final: _prev: packageSet final final;
    }
    // eachSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        lib = pkgs.lib;

        # Lazy self-reference: aliases inside packageSet resolve through this
        # very attribute set.
        packages = packageSet pkgs packages;

        supportedPackages = lib.filterAttrs (
          _: pkg: lib.meta.availableOn pkgs.stdenv.hostPlatform pkg
        ) packages;

        # Package names for the CI build matrices. Derived from the flake so
        # the lists can never drift from the real package set (hand-maintained
        # lists silently rotted and disabled every build job). Aliases map to
        # the same derivation and become instant cache hits in CI.
        ciPackages = builtins.attrNames supportedPackages;

        allPkg = pkgs.symlinkJoin {
          name = "all-packages";
          paths = builtins.attrValues supportedPackages;
        };
      in
      {
        inherit ciPackages;

        checks.github-workflows =
          pkgs.runCommand "github-workflows"
            {
              nativeBuildInputs = [
                pkgs.actionlint
                pkgs.zizmor
              ];
            }
            ''
              cd ${./.}
              actionlint .github/workflows/*.yml
              # Explicit file inputs: zizmor's project discovery needs a
              # .git that store copies do not have.
              zizmor --offline --min-severity=high .github/workflows/*.yml
              touch $out
            '';

        packages = packages // {
          all = allPkg;
        };
      }
    );
}
