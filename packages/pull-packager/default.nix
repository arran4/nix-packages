{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.14/pull-packager_0.0.14_linux_amd64.tar.gz"; sha256 = "3cdf5e6254dd7bdf4c663ff36998009836bf03d8229608ee8f9a9918abe20ec0"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.14/pull-packager_0.0.14_linux_arm64.tar.gz"; sha256 = "bad6991d651e83d1606581f50db30ba469cc23df066ee8a9848928510dbf41f3"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.14";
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
