#!/usr/bin/env bash
# Installs the tools of this project in Poolparty's Linux image, as root. See [setup] in .poolparty.toml.
set -euo pipefail

apt-get update -qq
apt-get install -y -qq --no-install-recommends libfuse3-dev pkg-config fuse3

curl -fsSL https://sh.rustup.rs | sh -s -- -yq --profile minimal --default-toolchain none
export PATH="$HOME/.cargo/bin:$PATH"
rustup toolchain install

case "$(uname -m)" in
  x86_64) go_arch=amd64 ;;
  aarch64) go_arch=arm64 ;;
esac
arch=$(uname -m)
curl -fsSL "https://github.com/casey/just/releases/download/1.54.0/just-1.54.0-${arch}-unknown-linux-musl.tar.gz" | tar -C /usr/local/bin -xzf - just
curl -fsSL "https://github.com/nextest-rs/nextest/releases/download/cargo-nextest-0.9.132/cargo-nextest-0.9.132-${arch}-unknown-linux-gnu.tar.gz" | tar -C "$HOME/.cargo/bin" -xzf -
curl -fsSL "https://github.com/bytecodealliance/wasm-tools/releases/download/v1.246.2/wasm-tools-1.246.2-${arch}-linux.tar.gz" | tar -C /usr/local/bin -xzf - --strip-components=1 "wasm-tools-1.246.2-${arch}-linux/wasm-tools"
curl -fsSL "https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_linux_${go_arch}.tar.gz" | tar -C /usr/local/bin -xzf - actionlint
