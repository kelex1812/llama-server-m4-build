# llama-server M4 Build

Pre-built `llama-server` binary from [llama.cpp](https://github.com/ggml-org/llama.cpp), compiled from source with **M4 Pro Metal optimizations**.

## Quick Install (for AI agents)

### Via install script (recommended for Hermes / coding agents)

```bash
# Terminal command for your agent to run:
curl -sL https://github.com/kelex1812/llama-server-m4-build/raw/main/install.sh | bash
```

This downloads the binary + dylibs to `~/llama-models/llama-server-built/`.

### Manual download

```bash
mkdir -p ~/llama-models/llama-server-built
cd ~/llama-models/llama-server-built

# Download binary and all dylibs
BASE="https://github.com/kelex1812/llama-server-m4-build/raw/main/bin"
curl -sL "$BASE/llama-server" -o llama-server
chmod +x llama-server

for lib in \
  libggml-base.0.14.0.dylib libggml-blas.0.14.0.dylib \
  libggml-cpu.0.14.0.dylib libggml-metal.0.14.0.dylib \
  libggml.0.14.0.dylib libllama-common.0.0.1.dylib \
  libllama.0.0.1.dylib libmtmd.0.0.1.dylib \
  libllama-server-impl.dylib; do
  curl -sL "$BASE/$lib" -o "$lib"
done

# Create .0 symlinks
curl -sL "$BASE/.symlinks.sh" | bash
```

### Hermes Agent Config (for agents setting up Hermes)

Add this to your Hermes `config.yaml` under `custom_providers`:

```yaml
custom_providers:
  - name: Llama Server
    base_url: http://127.0.0.1:8080/v1
```

Then start the server:

```bash
~/llama-models/llama-server-built/llama-server \
  -m /path/to/your/model.gguf \
  --port 8080 --host 127.0.0.1 \
  -c 32768 --flash-attn auto --no-webui
```

The server serves an OpenAI-compatible API at `http://127.0.0.1:8080/v1`.

## Performance

Tested on M4 Pro (12-core, 64GB) with Qwen3.6-35B-A3B Q4_K_M (21GB GGUF):

| Metric | Speed |
|--------|-------|
| Prompt processing | ~445 tok/s (264-token prompt) |
| Generation | ~50 tok/s |
| Time-to-first-token | ~550ms |
| Context window | 32K (configurable) |

## Build Details

| Attribute | Value |
|-----------|-------|
| llama.cpp commit | `76da245` |
| Compiler | AppleClang 21.0.0 for Darwin arm64 |
| Build flags | `-DCMAKE_BUILD_TYPE=Release -DLLAMA_METAL=ON -DGGML_METAL_NDEBUG=ON` |
| Host | macOS 26.5.1, Apple M4 Pro, 12 cores |
| Used on | Fortress of Solitude infrastructure |

## Models

Works with any GGUF model. Recommended for M4 Pro / 64GB:

- **Qwen3.6-35B-A3B Q4_K_M** (~21GB) — best speed/quality tradeoff
- **Qwen3-Coder-30B Q4_K_M** (~17GB) — coding specialist
- **Qwen3.6-27B Q4_K_M** (~16GB) — lightweight alternative

## Verification

```bash
$ ~/llama-models/llama-server-built/llama-server --version
version: 1 (76da245)
built with AppleClang 21.0.0.21000101 for Darwin arm64
```

## License

llama.cpp is MIT licensed. This build is a distribution of the official llama.cpp source at the stated commit hash.

---
*Maintained by kelex1812 — auto-built monthly from latest llama.cpp source.*
