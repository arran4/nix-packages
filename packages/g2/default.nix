# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.115/g2_0.0.115_linux_amd64.tar.gz"; sha256 = "92fdd0caaae9a9d003df523b21418317ccad9c79c80e0365534ba4672c268ee9"; };
    aarch64-linux = { url = "https://github.com/arran4/g2/releases/download/v0.0.115/g2_0.0.115_linux_arm64.tar.gz"; sha256 = "452e047ce583969078ffbed627c06989a8321b51ec7f90a035b76b1e162adc22"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "g2";
  version = "0.0.115";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 g2 "$out/bin/g2"

  '';
  meta = {
    description = "g2 Gentoo Tools";
    homepage = "https://arran4.github.io/g2/";
    license = lib.getLicenseFromSpdxIdOr "GPL-2.0-only" (throw "Unknown SPDX license; provide an explicit Nix license override");
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "g2";
  };
}

