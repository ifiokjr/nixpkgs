{ callPackage }:

callPackage ../pnpm/common.nix {
  pname = "pnpm-11";
  version = "11.29.1";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency) — v11";
  exeHash = "sha256-3Z9X2PHL67/jSfsVduhHmhjrnZXrNtlVpxKJJDnHSgU=";
  hashes = {
    "x86_64-linux" = "sha256-UrKbdciXwxGw3zqdE9EjhApSDnIK8GzusH7cbXN7tEw=";
    "aarch64-linux" = "sha256-+XNsHVhcUig+0SzC732oSq4fJtGqQYL3+U1ga8SKwuc=";
    "aarch64-darwin" = "sha256-fZeceCKi7lRBoWQND1849UoIXvPxFFBgAq+gKX8Iau4=";
  };
}
