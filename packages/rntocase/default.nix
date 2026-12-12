{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.4/rntocase_0.3.4_linux_amd64.tar.gz"; sha256 = "5785bd0b685698d6162c636d0cddbc0bd3274285c5b3a751e4bc398d029d337d"; };
    aarch64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.4/rntocase_0.3.4_linux_arm64.tar.gz"; sha256 = "109b00e6ffd15c5212c55d5f562388d2b77ef936c188a191d91895516acf7bf3"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rntocase";
  version = "0.3.4";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 rntocase "$out/bin/rntocase"

  '';
}
