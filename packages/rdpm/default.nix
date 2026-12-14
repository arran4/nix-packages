{ stdenvNoCC, fetchurl, lib, makeWrapper, git, coreutils }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.1.0/rdpm_0.1.0_linux_amd64.tar.gz"; sha256 = "517c2df59878f6c187c4e8a6eadf4e438e150e2c26f37ab5c2fa176776be52dd"; };
    aarch64-linux = { url = "https://github.com/arran4/rdpm/releases/download/v0.1.0/rdpm_0.1.0_linux_arm64.tar.gz"; sha256 = "bd386eeda329d2edc87a57c22cd2cd1f1ce000adf197cf26ad69173bf5919ba8"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rdpm";
  version = "0.1.0";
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

