#!/usr/bin/env bash
set -euo pipefail

# Hugo 0.170+ requires Dart Sass on PATH. Cloudflare Pages ships Embedded Dart
# Sass 1.62.1, which is too old, so install a current Dart Sass release first.
DART_SASS_VERSION="${DART_SASS_VERSION:-2.2.0}"

install_dart_sass() {
  local arch sass_arch tmp
  arch="$(uname -m)"
  case "$arch" in
    x86_64|amd64) sass_arch="linux-x64" ;;
    aarch64|arm64) sass_arch="linux-arm64" ;;
    *)
      echo "unsupported architecture for Dart Sass: $arch" >&2
      exit 1
      ;;
  esac

  tmp="$(mktemp -d)"
  curl -sfL -o "$tmp/dart-sass.tgz" \
    "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-${sass_arch}.tar.gz"
  mkdir -p "$HOME/.local"
  tar -C "$HOME/.local" -xf "$tmp/dart-sass.tgz"
  rm -rf "$tmp"
  export PATH="$HOME/.local/dart-sass:$PATH"
}

install_dart_sass
echo "Dart Sass: $(sass --version)"
echo "Hugo: $(hugo version)"

# Cloudflare Pages does not always fetch git submodules on its own.
git submodule update --init --recursive
hugo
