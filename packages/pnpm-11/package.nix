{ callPackage }:

callPackage ../pnpm/common.nix {
  pname = "pnpm-11";
  version = "11.29.2";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency) — v11";
  exeHash = "sha256-YFUfet9hz4IOMW1rFwI3cwTAEZ6JeCU9ssA1EThL8Yk=";
  hashes = {
    "x86_64-linux" = "sha256-5+IvjPtBp/RhGI8Mv/EopS8e95erML7k24A6R9EygV8=";
    "aarch64-linux" = "sha256-qTJk0rervKj7Lt5StYxyHyv/ClDA78IiXNP34yDp0NM=";
    "aarch64-darwin" = "sha256-GOOPtPajPbrTyLkq+4tXZSGManfhSXsvp9UnTBzuzjU=";
  };
}
