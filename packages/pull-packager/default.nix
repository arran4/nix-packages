{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.11/pull-packager_0.1.11_linux_amd64.tar.gz"; sha256 = "233103a8b5ff2278281de8f4956b1ec90f0792f2a4a5ce5e8663945520acc0fc"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.11/pull-packager_0.1.11_linux_arm64.tar.gz"; sha256 = "2b95f53d18d609aa7d784016b48a722c8dfce7b0c0805545a4538edb2c2b2d61"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.11";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"

    wrapProgram "$out/bin/pull-packager" --prefix PATH : "${lib.makeBinPath [ gh ]}"

  '';
  meta = {
    description = "Release and pull package definitions";
    homepage = "https://arran4.github.io/pull-packager/";
    license = lib.getLicenseFromSpdxIdOr "AGPL-3.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    platforms = builtins.attrNames assets;
    mainProgram = "pull-packager";
  };
}

