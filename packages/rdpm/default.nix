{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.5/rdpm_0.2.5_linux_amd64.tar.gz"; sha256 = "d1f4a0810717980845b1250d991ea6572bb61abeb4045c6cf7e761c3f33ff09d"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.5/rdpm_0.2.5_linux_arm64.tar.gz"; sha256 = "f863a4b2622e6f5db2ab4feb34798e46cd22fecb61369b853f1f3d90b59962d0"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.5";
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

