#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 path/to/cv.tex" >&2
  exit 2
fi

tex_source="$1"
project_root="$(cd "$(dirname "$0")/.." && pwd)"
build_dir="$project_root/.latex-build"
cache_dir="$build_dir/texmf-cache"
public_pdf="$project_root/files/cv.pdf"

mkdir -p "$build_dir" "$cache_dir"

TEXMFVAR="$cache_dir" \
TEXMFCACHE="$cache_dir" \
latexmk \
  -g \
  -lualatex \
  -synctex=1 \
  -interaction=nonstopmode \
  -file-line-error \
  -outdir="$build_dir" \
  "$tex_source"

cp "$build_dir/cv.pdf" "$public_pdf"
