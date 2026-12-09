{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.28.0";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-K6E1x8+cjX8HdgMJsVPMw4vnyQSFAbyQfY2xIGq4E6U=";
    "aarch64-linux" = "sha256-s7zwBmE3qIbpf/O+zXYEP6qqMp9MQKL4UlSTv6hWjFo=";
    "x86_64-darwin" = "sha256-8kis/zniwpjUjpYYiZBrpLjwgqQLHOf97L+CVpwxcX0=";
    "aarch64-darwin" = "sha256-Ju5l3LLD3teFcW4jP19Ke4JWsnWu8IZ8Vl64l/ew29M=";
  };
}
