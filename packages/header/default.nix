{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.8/header_0.0.8_linux_amd64.tar.gz"; sha256 = "158aa02653a54be5e21d0019b1038bca67b8e1378c4f1ef8a5146493b9557792"; };
    aarch64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.8/header_0.0.8_linux_arm64.tar.gz"; sha256 = "0850a3e0f7e54c71482bf93637713448d3cb89fa5bfc21fdfc0fbbd5f0d0a004"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "header";
  version = "0.0.8";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 header "$out/bin/header"

  '';
}
