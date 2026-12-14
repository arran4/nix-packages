let
  nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable";
  evaluate = system:
    let
      # Relax eligibility only to inspect metadata; installation remains subject
      # to the consumer's normal Nixpkgs configuration.
      pkgs = import nixpkgs {
        inherit system;
        config = { allowBroken = true; allowUnsupportedSystem = true; allowUnfree = true; };
      };
      packages = import ../default.nix { inherit pkgs; };
      licenseName = license: if builtins.isString license then license
        else license.spdxId or (license.shortName or "");
      licenses = value: map licenseName (if builtins.isList value then value else [ value ]);
      sourceName = value: value.shortName or "unknown";
    in builtins.mapAttrs (name: package: {
      version = package.version or "";
      description = package.meta.description or "";
      homepage = package.meta.homepage or "";
      licenses = licenses (package.meta.license or []);
      sourceProvenance = map sourceName (package.meta.sourceProvenance or []);
      broken = package.meta.broken or false;
      available = if package.meta ? platforms then pkgs.lib.meta.availableOn pkgs.stdenv.hostPlatform package else null;
    }) packages;
in {
  x86_64-linux = evaluate "x86_64-linux";
  aarch64-linux = evaluate "aarch64-linux";
}
