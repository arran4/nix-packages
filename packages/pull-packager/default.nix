# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.14/pull-packager_0.1.14_linux_amd64.tar.gz"; sha256 = "e5a4dac943eeb2d84e247212929e3aa6e56674e794a54abc8bb0b1ff62652d09"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.14/pull-packager_0.1.14_linux_arm64.tar.gz"; sha256 = "92548b5d1bc723a1b4fe475b95d57a6a5dd6206e5e284850482cb68d5a5e5fd3"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.14";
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

