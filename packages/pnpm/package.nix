{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.26.0";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-Zy9oQsxn8hQbHUUvRW2NyyYtCR5Gca+qPGEmZ4BuVM4=";
    "aarch64-linux" = "sha256-fwd3lUwCJvFoecBaHU477BZN6aOGE90DiTUXdoqO7Sg=";
    "x86_64-darwin" = "sha256-Eg7A4D4MaP0gLvS1tWDxaVvsKbN3VCtjdZO+5HcO9Vg=";
    "aarch64-darwin" = "sha256-5M85mVHWFm6YQ79QwHqROcW1968CPfzxgbaJgJwPjDo=";
  };
}
