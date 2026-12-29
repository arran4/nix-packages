# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.116/g2_0.0.116_linux_amd64.tar.gz"; sha256 = "0e7522e1180fce43f31d2619cdcea7f1eef2118f93196079d431b42ec09583e6"; };
    aarch64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.116/g2_0.0.116_linux_arm64.tar.gz"; sha256 = "b5f5f37b62564a70b9b3def9caab7c53bac223c2c108f44d72d4395c6b8bc0ff"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "g2";
  version = "0.0.116";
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

