# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.6/rntocase_0.3.6_linux_amd64.tar.gz"; sha256 = "c72db0e872a2e776796ced91e3a9a69c927d11110d4043f8e3345baca7a63d84"; };
    aarch64-linux = { url = "https://github.com/arran4/rntocase/releases/download/v0.3.6/rntocase_0.3.6_linux_arm64.tar.gz"; sha256 = "d3997d65adde1af8caa1e288e01aa5625243ff0433571d6d105daddf315dc8ad"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "rntocase";
  version = "0.3.6";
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

