{ callPackage }:

callPackage ./common.nix {
  pname = "pnpm";
  version = "12.31.0";
  description = "Fast, disk space efficient package manager (standalone, no Node.js dependency)";
  hashes = {
    "x86_64-linux" = "sha256-ALp697aMTVrTiWDP10bEG1Q5kVQuHDRioPyD4K79kmo=";
    "aarch64-linux" = "sha256-PjgB1UwrOZFgp8EOvcrMxdftKkzNlxQLJUbR7UgoWnM=";
    "x86_64-darwin" = "sha256-eF8w81q8EIrrRFVDjm8RTWRXWmOk/MvYHoE9gJXbygU=";
    "aarch64-darwin" = "sha256-Fp+Sz/FNdjO4MudxnRxSGDcdBYHp1rPhjydz37ir1fM=";
  };
}
