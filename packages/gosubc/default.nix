# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/go-subcommand/releases/download/v0.0.39/gosubc_0.0.39_linux_amd64.tar.gz"; sha256 = "78235d553112bf358969819fcd7f664b949e80323b0852d65c46f2e160e0aa92"; };
    aarch64-linux = { url = "https://github.com/arran4/go-subcommand/releases/download/v0.0.39/gosubc_0.0.39_linux_arm64.tar.gz"; sha256 = "602f51989f6f7a673c166ac7912383a2415251957da1947f0ad8cb163a5359e1"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "gosubc";
  version = "0.0.39";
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

