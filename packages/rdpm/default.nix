{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.3/rdpm_0.2.3_linux_amd64.tar.gz"; sha256 = "5abe53f15682be6f999336bab2042c75e01fa229d4f043bcbcf42712745d8b82"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.2.3/rdpm_0.2.3_linux_arm64.tar.gz"; sha256 = "e41d4314efc3aeebe22fc95c1fde8a06e87f0c2b1fba24da6d4a323142c388c5"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.2.3";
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

