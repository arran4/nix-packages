{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.5/rntocase_0.3.5_linux_amd64.tar.gz"; sha256 = "22825c79c432ab0caa80fe768fcad8a44615ce3672630ef9851a51f7b83191bf"; };
    aarch64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.5/rntocase_0.3.5_linux_arm64.tar.gz"; sha256 = "97eb55f28bcca519b02bf03bce3272d3e720ebe0b7fafe0f24e96a893d56dfaf"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rntocase";
  version = "0.3.5";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 rntocase "$out/bin/rntocase"

  '';
}
