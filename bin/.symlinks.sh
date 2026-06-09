#!/bin/bash
# Creates symlinks for the dylib files that llama-server loads at runtime.
# The binary links against .0.dylib names; the actual files are versioned.
set -e
cd "$(dirname "$0")"
ln -sf libggml-base.0.14.0.dylib libggml-base.0.dylib
ln -sf libggml-blas.0.14.0.dylib libggml-blas.0.dylib
ln -sf libggml-cpu.0.14.0.dylib libggml-cpu.0.dylib
ln -sf libggml-metal.0.14.0.dylib libggml-metal.0.dylib
ln -sf libggml.0.14.0.dylib libggml.0.dylib
ln -sf libllama-common.0.0.1.dylib libllama-common.0.dylib
ln -sf libllama.0.0.1.dylib libllama.0.dylib
ln -sf libmtmd.0.0.1.dylib libmtmd.0.dylib