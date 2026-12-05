#!/usr/bin/env bash

set -Eeuo pipefail

script_dir=$(
    cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &&
    pwd -P
)

repo_root=$(
    cd -- "$script_dir" &&
    git rev-parse --show-toplevel
)

cd -- "$repo_root"

echo "Repository: $repo_root"

git submodule sync build/

git submodule update --init --remote -- build/deps

git -C build/neovim/ fetch origin stable
commit_hash=$(
    git -C build/neovim/ rev-parse FETCH_HEAD
)
git -C build/neovim/ checkout --detach "$commit_hash"


echo
echo "Submodule status:"
git submodule status -- build/

echo
echo "Changed files:"
git status --short

