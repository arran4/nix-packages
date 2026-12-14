# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/mvcommon/releases/download/v1.0.12/mvcommon_1.0.12_linux_amd64.tar.gz"; sha256 = "173a31b76da9768e3c1a2b3e7765b97a747ff607f3bdc2d546173be4a7e154c9"; };
    aarch64-linux = { url = "https://github.com/arran4/mvcommon/releases/download/v1.0.12/mvcommon_1.0.12_linux_arm64.tar.gz"; sha256 = "5959f1cf2e645acc51c4ca3dd1e1d14c7c883f8314a8009e710ec177d8ad4f72"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "mvcommon";
  version = "1.0.12";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 mvcommon "$out/bin/mvcommon"

  '';
  meta = {
    description = "Tool for moving files into a folder where they have a common prefix";
    homepage = "https://github.com/arran4/mvcommon";
    license = lib.getLicenseFromSpdxIdOr "GPL-3.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "mvcommon";
  };
}

