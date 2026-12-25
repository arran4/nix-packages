# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.10/header_0.0.10_linux_amd64.tar.gz"; sha256 = "ad787babbd7efe21a2cc7df620e517d499bba8b78655b4ecc6d38b559da16f8f"; };
    aarch64-linux = { url = "https://github.com/arran4/header/releases/download/v0.0.10/header_0.0.10_linux_arm64.tar.gz"; sha256 = "566e5b0c056e498e695c6559c7dd6ef9c2bfc952913ba8df3920eaf19ce99f38"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "header";
  version = "0.0.10";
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

