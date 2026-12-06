#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

# Start with the recorded commit, then fetch main. Do not silently replace a
# recorded CV update with an older upstream version that has not received it.
# Without --force, Git preserves local changes that would be overwritten.
git submodule sync -- files/cv
git submodule update --init --checkout -- files/cv
recorded_cv_commit=$(git -C files/cv rev-parse HEAD)
git -C files/cv fetch origin main
latest_cv_commit=$(git -C files/cv rev-parse refs/remotes/origin/main)

if ! git -C files/cv merge-base --is-ancestor "$recorded_cv_commit" "$latest_cv_commit"; then
  echo 'CV update stopped: origin/main does not include the CV commit recorded by this website.' >&2
  echo 'Push the recorded CV commit to the CV repository before building or deploying.' >&2
  exit 1
fi

git -C files/cv checkout --detach "$latest_cv_commit"

if [[ ! -s files/cv/cv.pdf ]] || [[ "$(head -c 5 files/cv/cv.pdf)" != '%PDF-' ]]; then
  echo 'CV update failed: files/cv/cv.pdf is missing, empty, or not a PDF.' >&2
  exit 1
fi

echo "CV verified at commit $(git -C files/cv rev-parse HEAD)"
