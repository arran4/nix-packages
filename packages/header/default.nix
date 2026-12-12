{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.7/header_0.0.7_linux_amd64.tar.gz"; sha256 = "75a5cc792e8808587abacfec197e81442ec466ecd7556d375d1bcdb2a78fe8c4"; };
    aarch64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.7/header_0.0.7_linux_arm64.tar.gz"; sha256 = "94ce786e025b69a89b953a55dfb36c6bd9763c86188cdda4f74fec230143bee5"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "header";
  version = "0.0.7";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 header "$out/bin/header"

  '';
}
