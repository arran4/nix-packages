{ pkgs ? import <nixpkgs> {} }:
let
  inherit (pkgs) lib;
  # Receiver updates add packages/<name>/default.nix automatically.
  recipes = lib.filterAttrs
    (name: kind: kind == "directory" && builtins.pathExists (./packages + "/${name}/default.nix"))
    (builtins.readDir ./packages);
  # Keep catalogue metadata outside generated recipes until the producer
  # emits it itself.
  metadata.pull-packager = {
    description = "Generate and distribute package definitions from GitHub Releases";
    homepage = "https://arran4.github.io/pull-packager/";
    license = lib.licenses.agpl3Only;
    platforms = [ "x86_64-linux" "aarch64-linux" ];
    mainProgram = "pull-packager";
  };
  supported = name: kind:
    !(builtins.hasAttr name metadata) ||
    builtins.elem pkgs.stdenv.hostPlatform.system metadata.${name}.platforms;
in
lib.mapAttrs
  (name: kind:
    let package = pkgs.callPackage (./packages + "/${name}/default.nix") {};
    in if builtins.hasAttr name metadata then
      package.overrideAttrs (old: { meta = (old.meta or {}) // metadata.${name}; })
    else package)
  (lib.filterAttrs supported recipes)
