# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.7/rntocase_0.3.7_linux_amd64.tar.gz"; sha256 = "0274def41aaa7c8081836c52234b35926b76b1c5ec4d7bdfd9d49b55afad0d50"; };
    aarch64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.7/rntocase_0.3.7_linux_arm64.tar.gz"; sha256 = "07dfbe8ca787686365af07fb9f301e9075805d05304a51ce70e6ac93c159b81f"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rntocase";
  version = "0.3.7";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 rntocase "$out/bin/rntocase"

  '';
  meta = {
    description = "Some utilities to rename files, to upper, lower, title, camel, kebab, darwin case and many more";
    homepage = "https://github.com/arran4/rntocase";
    license = lib.getLicenseFromSpdxIdOr "GPL-3.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "rntocase";
  };
}

