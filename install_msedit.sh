#!/bin/bash
# ================================================
# Microsoft Edit installer for Linux
# Author: ChatGPT
# ================================================

set -e

echo "🟦 Installing dependencies..."
sudo apt update
sudo apt install -y git curl build-essential

echo "🟦 Installing Rust (if missing)..."
if ! command -v rustc &>/dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source $HOME/.cargo/env
fi

echo "🟦 Cloning Microsoft Edit..."
if [ ! -d "$HOME/edit" ]; then
    git clone https://github.com/microsoft/edit "$HOME/edit"
else
    echo "ℹ️  Directory ~/edit already exists, skipping clone."
fi

cd "$HOME/edit"

echo "🟦 Building Edit in release mode..."
cargo build --release

echo "🟦 Installing binary to /usr/local/bin..."
sudo cp ./target/release/edit /usr/local/bin/

echo "✅ Done! You can now run it like this:"
echo "   edit filename.txt"
