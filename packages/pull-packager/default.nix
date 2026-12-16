# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.15/pull-packager_0.1.15_linux_amd64.tar.gz"; sha256 = "9770af84f7b069c0f763f6a3ef34ab6585bb56efb1d475a2819c1be68feb9a62"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.15/pull-packager_0.1.15_linux_arm64.tar.gz"; sha256 = "76cb5111145a0be795e3b92ebf0ebd95275a310fbfcaa858b198a1aa08444796"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.15";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pull-packager "$out/bin/pull-packager"

    wrapProgram "$out/bin/pull-packager" --prefix PATH : "${lib.makeBinPath [ gh ]}"

  '';
  meta = {
    description = "Release and pull package definitions";
    homepage = "https://arran4.github.io/pull-packager/";
    license = lib.getLicenseFromSpdxIdOr "AGPL-3.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "pull-packager";
  };
}

