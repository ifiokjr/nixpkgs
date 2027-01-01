{ callPackage }:

callPackage ../pnpm/common.nix {
  pname = "pnpm-10";
  version = "10.34.11";
  hashes = {
    "x86_64-linux" = "sha256-dP5biuGPY9JEB7Vs4Bl/asC11k140ZnjfsCU3VIN/+8=";
    "aarch64-linux" = "sha256-AUh98Km96UEpETnaBd53pLzXqeJ1rFBJscPWB0RJ7kE=";
    "x86_64-darwin" = "sha256-+D3oXpyHLdbDVibR+DdVjAL15VeWxxw9rfqtFPjMw28=";
    "aarch64-darwin" = "sha256-Y86AXYRzWUPOyXHHUtBfs72pAWRSBzv0Po5ovrXAZ/w=";
  };
}
