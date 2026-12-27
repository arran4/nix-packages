# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.11/header_0.0.11_linux_amd64.tar.gz"; sha256 = "c87870fcbc37cc00b989987c6dbb85f2827a32a01de47e56027e0cc8507a28fa"; };
    aarch64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.11/header_0.0.11_linux_arm64.tar.gz"; sha256 = "fa701a493d044ff4cd7cce00b3f3a66d0a736c404a6f8ec1ed4fb00b36eb5f9f"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "header";
  version = "0.0.11";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 header "$out/bin/header"

  '';
  meta = {
    description = "Go CLI and library for extracting, validating, editing and visualizing website metadata, including Open Graph, Twitter Cards, JSON-LD and App Links.";
    homepage = "https://arran4.github.io/header/";
    license = lib.getLicenseFromSpdxIdOr "MIT" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "header";
  };
}

