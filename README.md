# Arran's Nix packages

[Browse the searchable package catalogue](https://arran4.github.io/nix-packages/) once Pages is deployed.

Nix expressions for applications developed by Arran Ubels, for Nix users on supported Linux systems. These recipes are available for general use and personal development environments.

## Get the package collection

Install [Nix](https://nixos.org/download/) and Git, then clone:

```sh
git clone https://github.com/arran4/nix-packages.git
cd nix-packages
```

Browse [available packages](packages/). This repository supplies Nix expressions; it is not a binary cache or a registered Nix channel.

## Build and install

For example, build Pull Packager using a compatible nixpkgs revision:

```sh
nix build --impure --expr 'let pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable") {}; in pkgs.callPackage ./packages/pull-packager/default.nix {}'
./result/bin/pull-packager help
```

Install into your user profile:

```sh
nix profile install --impure --expr 'let pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable") {}; in pkgs.callPackage ./packages/pull-packager/default.nix {}'
```

These examples use the nix-command and flakes experimental features. For reproducibility, pin nixpkgs to a known revision in your own configuration. You can also use the expressions with your own `pkgs.callPackage` in a NixOS or Home Manager configuration.

## Import the package set

The root expression accepts an existing Nixpkgs package set and exposes recipes by name. For example, from the cloned repository:

```sh
nix build --impure --expr 'let pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable") {}; in (import ./default.nix { inherit pkgs; }).pull-packager'
```

This package set is being prepared for the [Nix User Repository (NUR)](https://nur.nix-community.org/). It is not registered yet.

## Update or remove

Pull the latest recipes using `git pull --ff-only`, then rebuild. For profile installations, use `nix profile list` to find the installed entry and `nix profile remove <entry>` before reinstalling the updated expression. Declarative installations should update through their existing configuration.

## Package updates and support

See [update releases](https://github.com/arran4/nix-packages/releases), [Nix documentation](https://nix.dev/), and [application repositories](https://arran4.github.io/). Report recipe problems in [issues](https://github.com/arran4/nix-packages/issues).

## Maintainers

[Pull Packager](https://arran4.github.io/pull-packager/) retrieves expressions and verifies them with native Nix builds before publishing updates.

### Catalogue maintenance

The Pages workflow uses [nix-site-action](https://github.com/arran4/nix-site-action) to evaluate the root Nix package set on both supported Linux architectures and render a static catalogue. Enable Settings → Pages → Source: GitHub Actions. Pull requests produce previews; only main deploys. This does not require NUR registration.

## Licensing and automation

The original packaging expressions, catalogue and repository infrastructure are licensed under the [MIT licence](LICENSE). The applications and their release binaries retain their respective upstream licences, recorded in Nix package metadata. Generated template material is covered by Pull Packager's separate MIT template grant; preserve third-party notices where applicable.

Pull Packager deterministically generates and retrieves release-based recipes. GitHub Actions evaluates and builds changed packages on supported systems. Successful verified candidates may be published automatically under the configured receiver policy; failed candidates require review. AI assistance has been used in developing packaging tools, recipes, workflows and documentation, with maintainer review of changes. Automated checks are not a claim that every update received individual manual review. Initial NUR registration requires separate maintainer approval.
