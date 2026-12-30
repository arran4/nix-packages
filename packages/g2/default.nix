# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.117/g2_0.0.117_linux_amd64.tar.gz"; sha256 = "53c66a8285879a0789b0b18d8f1b4c5914b18288896c883e371d7014a4f45374"; };
    aarch64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.117/g2_0.0.117_linux_arm64.tar.gz"; sha256 = "7a9e25dd5761466b57a91c85767fd4a39c400346af674cb688e6bc633460356a"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "g2";
  version = "0.0.117";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 g2 "$out/bin/g2"

  '';
  meta = {
    description = "g2 Gentoo Tools";
    homepage = "https://arran4.github.io/g2/";
    license = lib.getLicenseFromSpdxIdOr "GPL-2.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "g2";
  };
}

