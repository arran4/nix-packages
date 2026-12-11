{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.8/pull-packager_0.0.8_linux_amd64.tar.gz"; sha256 = "8e07b91c398c0049810038b33f441e506f7b35961ce4a75d8ad73a4a41d65a0b"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.8/pull-packager_0.0.8_linux_arm64.tar.gz"; sha256 = "eaf26f2a52cc4f81b4492d5b7ab1453586eb76963d82cb904b0b9e4da2a20da5"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.8";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"
  '';
}
