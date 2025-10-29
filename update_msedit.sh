#!/bin/bash
# ================================================
# Microsoft Edit updater for Linux
# Author: ChatGPT
# ================================================

set -e

echo "🟦 Updating Rust toolchain..."
rustup update

echo "🟦 Updating Microsoft Edit source..."
cd "$HOME/edit"
git fetch origin
git reset --hard origin/main

echo "🟦 Rebuilding in release mode..."
cargo build --release

echo "🟦 Updating system binary..."
sudo cp ./target/release/edit /usr/local/bin/

echo "✅ Microsoft Edit has been updated successfully!"
