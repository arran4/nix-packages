# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.16/pull-packager_0.1.16_linux_amd64.tar.gz"; sha256 = "419e7520e367790d279602fba1b4a90b1ae2e91e60e06881e2e4932b41f82abe"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.16/pull-packager_0.1.16_linux_arm64.tar.gz"; sha256 = "bbe501882f6416284b380cda11752bc0fe60ec3cd5247c3600564ec2a0290409"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.16";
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

