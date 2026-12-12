{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.5/pull-packager_0.1.5_linux_amd64.tar.gz"; sha256 = "9888e28774b4dd47dfa7714d677edf17e55f179246f4b838e11c08d1b7cbb0ee"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.5/pull-packager_0.1.5_linux_arm64.tar.gz"; sha256 = "f5507e124f18cc6174edf55a0205fbc31a7464683fecc1aa7abd91773cad2744"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.5";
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
