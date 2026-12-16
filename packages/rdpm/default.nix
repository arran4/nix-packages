{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.1/rdpm_0.2.1_linux_amd64.tar.gz"; sha256 = "28579f17a0e17598e7d7fd35410b3b35532a86df10f6d0d85f2b1d348582d1eb"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.1/rdpm_0.2.1_linux_arm64.tar.gz"; sha256 = "d8eab136fdf712df06f788474f6313d893cb6ab7b9781be309c2aaf3d0d52732"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.1";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 rdpm "$out/bin/rdpm"

    wrapProgram "$out/bin/rdpm" --prefix PATH : "${lib.makeBinPath [ git coreutils ]}"

  '';
  meta = {
    description = "Keyboard-first development project and container launcher";
    homepage = "https://github.com/arran4/rdpm";
    license = lib.getLicenseFromSpdxIdOr "MIT" (throw "Unknown SPDX license; provide an explicit Nix license override");
    platforms = builtins.attrNames assets;
    mainProgram = "rdpm";
  };
}

