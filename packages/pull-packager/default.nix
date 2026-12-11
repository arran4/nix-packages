{ stdenvNoCC, fetchurl }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.9/pull-packager_0.0.9_linux_amd64.tar.gz"; sha256 = "eee465558699663638bbe6f5525c9348544817307a302695fb1d25f8c8339e78"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.0.9/pull-packager_0.0.9_linux_arm64.tar.gz"; sha256 = "6ef0ca68b121a65664f123568dd7b874c0abe6d2b0036d85350dc2fac5e03b14"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.0.9";
  src = fetchurl assets.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"
  '';
}
