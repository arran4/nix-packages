# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Arran Ubels (original packaging template material)
# Licence notice: https://github.com/arran4/pull-packager/blob/main/defaults/LICENSE
{ stdenvNoCC, fetchurl, lib, makeWrapper, gh }:
let
  assets = {
    x86_64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.13/pull-packager_0.1.13_linux_amd64.tar.gz"; sha256 = "ede42e2457e9d25daea9264d7cd450cb0707b1d58169c22895d542b8c6585005"; };
    aarch64-linux = { url = "https://github.com/arran4/pull-packager/releases/download/v0.1.13/pull-packager_0.1.13_linux_arm64.tar.gz"; sha256 = "f50f8146969c95f8474c511e8eb25eec8772446f319b889b00ba2f3e1d716b6f"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "pull-packager";
  version = "0.1.13";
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

