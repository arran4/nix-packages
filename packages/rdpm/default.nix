{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.4/rdpm_0.2.4_linux_amd64.tar.gz"; sha256 = "d4d49104f0b0080f030bb9f818c95e077d3b88af5b3be565ab3838aac1a3a009"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.4/rdpm_0.2.4_linux_arm64.tar.gz"; sha256 = "c682a911f064e1acf3a8c3b98bc88e180ea97c676df07e9c46d7781e589764da"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.4";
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

