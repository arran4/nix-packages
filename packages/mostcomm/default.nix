# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/mostcomm/releases/download/v1.2.12/mostcomm_1.2.12_linux_amd64.tar.gz"; sha256 = "8f23728156df6ce6c8ca990c167abaeb1987e9b70aec62091308bcaaa5e90015"; };
    aarch64-linux = { url = "https://github.com/arran4/mostcomm/releases/download/v1.2.12/mostcomm_1.2.12_linux_arm64.tar.gz"; sha256 = "97a6097e1cab239a4888ae2ddda7a0520aec1509597c4c746d61c687d81caae1"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "mostcomm";
  version = "1.2.12";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 mostcomm "$out/bin/mostcomm"

  '';
  meta = {
    description = "A cli utility for finding the most common and sorting by length, lines-sets in a text file";
    homepage = "https://github.com/arran4/mostcomm";
    license = lib.getLicenseFromSpdxIdOr "MIT" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "mostcomm";
  };
}

