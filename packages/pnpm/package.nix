{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.30.1";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-o4DBLLcND0Cx5jLKHRnZwb5rlb+ohd8oThGz4Eye7u8=";
    "aarch64-linux" = "sha256-l3eOtzfHQl7ko2N9noOrmxYxz9Rx79aN69P+9ob6wgA=";
    "x86_64-darwin" = "sha256-se1WrVKFUSPeW/cQR0KRjaEW5vpJ/q5SDuqmCnL6jno=";
    "aarch64-darwin" = "sha256-7Q1e84gyK2qYWonKSR4l4hWUL9wsMToA9fjeFWgPgnQ=";
  };
}
