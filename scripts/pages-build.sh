#!/usr/bin/env bash
set -euo pipefail

# Cloudflare Pages does not always fetch git submodules on its own.
git submodule update --init --recursive
hugo
