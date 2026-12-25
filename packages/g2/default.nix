# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.113/g2_0.0.113_linux_amd64.tar.gz"; sha256 = "000270d1388e9120a8754c02ea471b9a66ff855f5e48e1e0ca974a887b229e7b"; };
    aarch64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.113/g2_0.0.113_linux_arm64.tar.gz"; sha256 = "531da275b5d060f00450f6d6115e13e9059c7056e36abaff5694cd116f076188"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "g2";
  version = "0.0.113";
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

