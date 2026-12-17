{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.2/rdpm_0.2.2_linux_amd64.tar.gz"; sha256 = "d77b61ddff905a48c826838540f7fe890b5bbc0ad382675211d451fdb44adea4"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.2/rdpm_0.2.2_linux_arm64.tar.gz"; sha256 = "aadcd0001ac14dc70f7fee1419d15e142db0c3cbb275825877ba3ca03a18b680"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.2";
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

