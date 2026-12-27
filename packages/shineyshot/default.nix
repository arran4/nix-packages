{ stdenvNoCC, fetchurl, lib }:
let
  assets = {
    aarch64-linux = { url = "https://github.com/arran4/shineyshot/releases/download/v1.0.10/shineyshot_1.0.10_Linux_arm64.tar.gz"; sha256 = "a621402e8acc1045c34ef28b2884ddb37fa4d82934f3967d8a427d2666df8dc1"; };
    x86_64-linux = { url = "https://github.com/arran4/shineyshot/releases/download/v1.0.10/shineyshot_1.0.10_Linux_x86_64.tar.gz"; sha256 = "39c03f213d7d7b776b143a8dffdc94bc3fb50bb7bcd393ae11536b5d939d770f"; };
  };
in stdenvNoCC.mkDerivation {
  pname = "shineyshot";
  version = "1.0.10";
  src = if builtins.hasAttr stdenvNoCC.hostPlatform.system assets then fetchurl assets.${stdenvNoCC.hostPlatform.system} else null;
  sourceRoot = ".";
  dontBuild = true;
  dontStrip = true;
  installPhase = ''
    runHook preInstall
    install -Dm755 shineyshot "$out/bin/shineyshot"
    install -Dm644 assets/shineyshot.desktop "$out/share/applications/shineyshot.desktop"
    install -Dm644 assets/icons/shineyshot.svg "$out/share/icons/hicolor/scalable/apps/shineyshot.svg"
    install -Dm644 docs/shineyshot.1 "$out/share/man/man1/shineyshot.1"
    install -Dm644 README.md "$out/share/doc/shineyshot/README.md"
    install -Dm644 LICENSE "$out/share/licenses/shineyshot/LICENSE"
    runHook postInstall
  '';
  meta = {
    description = "Screenshot capture and annotation for X11 and Wayland";
    homepage = "https://github.com/arran4/shineyshot";
    license = lib.licenses.agpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames assets;
    mainProgram = "shineyshot";
  };
}
