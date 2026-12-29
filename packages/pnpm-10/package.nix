{ callPackage }:

callPackage ../pnpm/common.nix {
  pname = "pnpm-10";
  version = "10.34.10";
  hashes = {
    "x86_64-linux" = "sha256-Wk3weKPjZhhZ8+rYXDDY14LfpaAmzzMmazbBWvXrGGQ=";
    "aarch64-linux" = "sha256-NT3VlCn5lBc1S1C2lzg5QFO8PoB4nP5FpDGocHyVA6A=";
    "x86_64-darwin" = "sha256-C20Hx0hnDAj4pS/npKBrNXdZ+dU4C+je20KW7IjpagE=";
    "aarch64-darwin" = "sha256-Isny6UGC1f4JRdwFxYFY5cTY3izbom/U0ePqaVJOabw=";
  };
}
