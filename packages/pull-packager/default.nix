{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.10/pull-packager_0.1.10_linux_amd64.tar.gz"; sha256 = "513239083c60655c4ac8aa1255fc409a333ce02dd1a04e29a647255317b7c692"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.10/pull-packager_0.1.10_linux_arm64.tar.gz"; sha256 = "4216d9db007b6a78c2a7297e85d3cd39dee216da2e74dd86b9a25061fb084ee1"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.10";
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

