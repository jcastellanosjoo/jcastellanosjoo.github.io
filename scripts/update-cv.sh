#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

# Fetch the configured branch, rather than the website's recorded CV commit.
# Without --force, Git preserves local changes that would be overwritten.
git submodule sync -- files/cv
git submodule update --init --remote --checkout -- files/cv

if [[ ! -s files/cv/cv.pdf ]] || [[ "$(head -c 5 files/cv/cv.pdf)" != '%PDF-' ]]; then
  echo 'CV update failed: files/cv/cv.pdf is missing, empty, or not a PDF.' >&2
  exit 1
fi

echo "CV verified at commit $(git -C files/cv rev-parse HEAD)"
