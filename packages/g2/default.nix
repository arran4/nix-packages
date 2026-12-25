# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.114/g2_0.0.114_linux_amd64.tar.gz"; sha256 = "589c9cdc7c3a548bdb9d0f8ed3977b68c144737c802546080f9441f944114e43"; };
    aarch64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.114/g2_0.0.114_linux_arm64.tar.gz"; sha256 = "18a1a246d7a9412f71d42a302834908d7c68537c154784b51f12708551205aba"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "g2";
  version = "0.0.114";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 g2 "$out/bin/g2"

  '';
  meta = {
    description = "g2 Gentoo Tools";
    homepage = "https://pkg.go.dev/github.com/arran4/g2";
    license = lib.getLicenseFromSpdxIdOr "GPL-2.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "g2";
  };
}

