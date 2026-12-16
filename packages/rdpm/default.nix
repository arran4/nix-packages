{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.0/rdpm_0.2.0_linux_amd64.tar.gz"; sha256 = "fcdede6c125b7121c771a8c8578a00b7b5d09aebf4826d290db7ab3fa655afa1"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.0/rdpm_0.2.0_linux_arm64.tar.gz"; sha256 = "6671e5af3befc71fa5c0b166bca7c5e77e06b5e6f2ad6c39ebbb3e907b2b4a40"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.0";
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

