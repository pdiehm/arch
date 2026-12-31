#!/usr/bin/env bash

set -euo pipefail
PKGS=(pkgs/*/.nvchecker.toml)

pkgctl version upgrade "${PKGS[@]%/*}"
git add pkgs/*/PKGBUILD

git submodule update --init --remote
git submodule status | sed -En "s/^\+\S+ (\S+) .*$/\1/p" | xargs -r git add

if ! git diff --staged --quiet; then
  git config user.name "github-actions[bot]"
  git config user.email "github-actions[bot]@users.noreply.github.com"
  git commit --message "chore: update packages"
fi
