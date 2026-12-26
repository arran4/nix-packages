# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/directoryGrouperBySize/releases/download/v1.0.4/directoryGrouperBySize_1.0.4_linux_amd64.tar.gz"; sha256 = "f7ffe5f11493b9df22f49d80302f72d01521182886613c767e3323f61b5715c6"; };
    aarch64-linux = { url = "https://github.com/arran4/directoryGrouperBySize/releases/download/v1.0.4/directoryGrouperBySize_1.0.4_linux_arm64.tar.gz"; sha256 = "b7d85018e49d39b279a5c82f37fb36236b5cc427772291e9d44e599d4213ab93"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "directorygrouperbysize";
  version = "1.0.4";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 directoryGrouperBySize "$out/bin/directoryGrouperBySize"

  '';
  meta = {
    description = "Group directory listings into sets that fit fixed-size storage";
    homepage = "https://github.com/arran4/directoryGrouperBySize";
    license = lib.getLicenseFromSpdxIdOr "MIT" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "directoryGrouperBySize";
  };
}

