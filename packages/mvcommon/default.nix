{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/mvcommon/releases/download/v1.0.11/mvcommon_1.0.11_linux_amd64.tar.gz"; sha256 = "e0b3b3eb290791f2f4f4e706fdbd6c8575ee87319ed9821fc8ec5f24bec5fcd5"; };
    aarch64-linux = { url = "https://github.com/arran4/mvcommon/releases/download/v1.0.11/mvcommon_1.0.11_linux_arm64.tar.gz"; sha256 = "f0d682566798c0712f8fc46bcc3e7b31e1d0413e8a94e2024fe947b3c0bb8fca"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "mvcommon";
  version = "1.0.11";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 mvcommon "$out/bin/mvcommon"

  '';
}
