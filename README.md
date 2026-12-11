# nix-packages

Nix package expressions. Clone the repository and use nixpkgs.callPackage on packages/<name>/default.nix. This is a recipe collection, not a binary cache.

Daily or manual retrieval uses [Pull Packager](https://arran4.github.io/pull-packager/). Candidates are built and tested in native package-manager environments before committing. Repository changes and PRs also run verification. Publication is temporarily commit-only until calendar-versioned release summaries are available.
