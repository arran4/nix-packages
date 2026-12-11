# nix-packages

**Bootstrap only — unverified; no scheduled CI or publication enabled.**

Nix binary package expressions. Each packages/<name>/default.nix should be callable with nixpkgs.callPackage. Use nix-build -E 'with import <nixpkgs> {}; callPackage ./packages/<name>/default.nix {}' after reviewing. Flake integration and optional binary cache are deferred.

## Synchronisation

The manual Pull workflow uses [Pull Packager](https://github.com/arran4/pull-packager) once public and accessible. Edit `.pull-packaging.txtar` to list trusted producer repositories. The workflow stages files and uploads a candidate artifact, without committing or publishing. Review the candidate before enabling a permanent publishing pipeline. No changes to source repositories are needed until explicitly approved.

## Verification

Manual Verify workflow is a starter; native end-to-end verification and publication are tracked in Issues. No automatic jobs while private.
