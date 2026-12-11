{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.3/pull-packager_0.0.3_linux_amd64.tar.gz"; sha256 = "60b40e50fdcc336a58f86f09cfaf6cb85df6c7ac1d78b7eb308cc024cd4f77e2"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.3/pull-packager_0.0.3_linux_arm64.tar.gz"; sha256 = "15229cf322e1279982173c1e7b17a5b134260a840498d5e50beb8cea1dce69d8"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.3";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"
  '';
}
