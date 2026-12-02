{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.25.1";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-2HpPJoJ+j7jn8/Ms5ngXmAsIga5xbMyUgg5l7XxGZps=";
    "aarch64-linux" = "sha256-Wvk7dNXPu0yM4k3jmPO/9rJEcTIqVHqcKtg4AQjG6RQ=";
    "x86_64-darwin" = "sha256-ZuHUtmi7LsoOBB/OP5Zky9VWUz5yON9ydajGyBmkjHU=";
    "aarch64-darwin" = "sha256-4kPJX2vdFhRp6QTYT4CiAjPDT36faKkSk9KtVLG+PTA=";
  };
}
