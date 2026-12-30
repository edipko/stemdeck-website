#!/usr/bin/env bash
# Firebase Hosting predeploy check (R4-057): deploy only what is on origin/main.
# A stale or edited checkout could publish old pages and drop security headers.
set -euo pipefail

cd "$(dirname "$0")/.."

stop() {
  echo "Deploy stopped: $1" >&2
  exit 1
}

git fetch --quiet origin main || stop "could not fetch origin/main, so the checkout cannot be verified."

changes="$(git status --porcelain --untracked-files=all)" || stop "git status failed."
[ -z "$changes" ] || stop "the working tree is not clean. Commit, merge or remove these first:
$changes"

# Git-ignored files are still uploaded by Hosting unless they are dotfiles.
ignored="$(git ls-files --others --ignored --exclude-standard -- public | grep -v -E '(^|/)(\.|node_modules/)' || true)"
[ -z "$ignored" ] || stop "public/ holds ignored files that would be uploaded:
$ignored"

head="$(git rev-parse HEAD)"
main="$(git rev-parse refs/remotes/origin/main)"
[ "$head" = "$main" ] || stop "HEAD ($head) is not origin/main ($main). Check out main and pull first."
