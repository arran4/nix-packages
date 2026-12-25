# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/go-subcommand/releases/download/v0.0.38/gosubc_0.0.38_linux_amd64.tar.gz"; sha256 = "51b7b5ef55bf3300850aee8b72acedc26aac8d009cc878c4a43a9725016b9847"; };
    aarch64-linux = { url = "https://github.com/arran4/go-subcommand/releases/download/v0.0.38/gosubc_0.0.38_linux_arm64.tar.gz"; sha256 = "bcfab60d1921e52b2957d1b9ccded06f3f2331f8262f853c9cf6df037e46e327"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "gosubc";
  version = "0.0.38";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 gosubc "$out/bin/gosubc"

  '';
  meta = {
    description = "Generates dependencyless go command line argument subcommand system";
    homepage = "https://arran4.github.io/go-subcommand/";
    license = lib.getLicenseFromSpdxIdOr "BSD-3-Clause" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "gosubc";
  };
}

