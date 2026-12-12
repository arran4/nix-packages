{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.6/pull-packager_0.1.6_linux_amd64.tar.gz"; sha256 = "ba4445fbedf2b76405b357b3e1690e5df384eef56726e39b50d2298983672168"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.6/pull-packager_0.1.6_linux_arm64.tar.gz"; sha256 = "821196ad5f8cf2921edd368025a22da7871b7298497f540791a2ef42d88afbeb"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.6";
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
