{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.3/pull-packager_0.1.3_linux_amd64.tar.gz"; sha256 = "68d2686b4d2ba720379f60eb90963983218a27694b6d2097183c4cfcb5f51c0d"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.3/pull-packager_0.1.3_linux_arm64.tar.gz"; sha256 = "39ad396a709469e90c596c9a4fb39afc67e056cfc641853cb54c54017daad274"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.3";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"

    wrapProgram "$out/bin/pull-packager" --prefix PATH : "${lib.makeBinPath [ gh ]}"

  '';
}
