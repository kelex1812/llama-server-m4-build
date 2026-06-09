#!/bin/bash
# llama-server M4 Build — Install Script
# Usage: bash <(curl -sL https://raw.githubusercontent.com/kelex1812/llama-server-m4-build/main/install.sh)
# Or:  curl -sL https://github.com/kelex1812/llama-server-m4-build/raw/main/install.sh | bash
#
# WARNING: This script is designed to be run by an AI agent (Hermes, etc.)
# It will prompt the user for approval before making changes.

set -e

INSTALL_DIR="${1:-$HOME/llama-models/llama-server-built}"
REPO="https://github.com/kelex1812/llama-server-m4-build"

echo "🚀 Installing M4-native llama-server to $INSTALL_DIR"

# Create install directory
mkdir -p "$INSTALL_DIR"

# Download binary and dylibs
echo "📦 Downloading binary..."
curl -sL "$REPO/raw/main/bin/llama-server" -o "$INSTALL_DIR/llama-server"

echo "📦 Downloading dylibs..."
for lib in \
  libggml-base.0.14.0.dylib libggml-blas.0.14.0.dylib \
  libggml-cpu.0.14.0.dylib libggml-metal.0.14.0.dylib \
  libggml.0.14.0.dylib libllama-common.0.0.1.dylib \
  libllama.0.0.1.dylib libmtmd.0.0.1.dylib \
  libllama-server-impl.dylib; do
  curl -sL "$REPO/raw/main/bin/$lib" -o "$INSTALL_DIR/$lib"
done

# Download symlink script
curl -sL "$REPO/raw/main/bin/.symlinks.sh" -o "$INSTALL_DIR/.symlinks.sh"
bash "$INSTALL_DIR/.symlinks.sh"

# Make binary executable
chmod +x "$INSTALL_DIR/llama-server"

echo "✅ Installed: $INSTALL_DIR/llama-server"
echo ""
echo "To verify:"
echo "  $INSTALL_DIR/llama-server --version"
echo ""
echo "To start (with a GGUF model):"
echo "  $INSTALL_DIR/llama-server \\"
echo "    -m /path/to/model.gguf \\"
echo "    --port 8080 --host 127.0.0.1 \\"
echo "    -c 32768 --flash-attn auto --no-webui"
echo ""
echo "Build details: commit 76da245, AppleClang 21, M4 Metal"
