{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.6/pull-packager_0.0.6_linux_amd64.tar.gz"; sha256 = "c47138b969e2cf19f5b713221929e126448570111e2fbdaf347ffb5466aee5d6"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.6/pull-packager_0.0.6_linux_arm64.tar.gz"; sha256 = "5d0e584ba92fdbf95e4ac8d1f562c2f2559a0385e7aa34309c7886a59a4b1047"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.6";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"
  '';
}
