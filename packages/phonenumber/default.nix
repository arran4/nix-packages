# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/phonenumber/releases/download/v1.0.17/phonenumber_1.0.17_linux_amd64.tar.gz"; sha256 = "8cbe134e82a1381569d3545c58b0a014605ababba58b2be57cfde10840df8a08"; };
    aarch64-linux = { url = "https://github.com/arran4/phonenumber/releases/download/v1.0.17/phonenumber_1.0.17_linux_arm64.tar.gz"; sha256 = "5a6fb5757d934f8edec4e08691c928c91ce759994231bc16d4cba638ce0bb51d"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "phonenumber";
  version = "1.0.17";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 drawphonecli "$out/bin/drawphonecli"

  '';
  meta = {
    description = "Nokia keypad simulator and multi-tap encoding generator";
    homepage = "https://github.com/arran4/phonenumber";
    license = lib.getLicenseFromSpdxIdOr "GPL-3.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "drawphonecli";
  };
}

