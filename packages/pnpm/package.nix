{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.29.0";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-VYE7BPeO2Lr3q1cs+Zirdwc5mhpkz1OsyyMUVRCNBek=";
    "aarch64-linux" = "sha256-o5LTQhsYX1xOsIsZpugNtr6UFS2lRhNvqQWBh477aUM=";
    "x86_64-darwin" = "sha256-bVRuZiHiQAC6Gyj3/RuZTwnbJRaov1QVNkriXPyF/N0=";
    "aarch64-darwin" = "sha256-xY1QF4qaeEOGkC0ZoM6HkoHzMr3Qdx8te9YELRP1K9k=";
  };
}
