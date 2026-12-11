let
  nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable";
  evaluate = system:
    let
      pkgs = import nixpkgs { inherit system; };
      packages = import ../default.nix { inherit pkgs; };
      licenseName = license: if builtins.isString license then license
        else license.spdxId or (license.shortName or "");
      licenses = value: map licenseName (if builtins.isList value then value else [ value ]);
    in builtins.mapAttrs (name: package: {
      version = package.version or "";
      description = package.meta.description or "";
      homepage = package.meta.homepage or "";
      licenses = licenses (package.meta.license or []);
    }) packages;
in {
  x86_64-linux = evaluate "x86_64-linux";
  aarch64-linux = evaluate "aarch64-linux";
}
