{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.5/pull-packager_0.0.5_linux_amd64.tar.gz"; sha256 = "672eeda24807fcb0b996057adbfc6d7adf3b5792d2c0c4718bbe194e5350d6ad"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.5/pull-packager_0.0.5_linux_arm64.tar.gz"; sha256 = "e9fe06d7c5717e6741f4634a4bc15aaf19541d2592b6ad07257e18d29849bed9"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.5";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"
  '';
}
