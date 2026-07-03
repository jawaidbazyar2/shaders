# shaders

HLSL fragment shaders and a small build pipeline for cross-compiling them to Metal via [SDL_shadercross](https://github.com/libsdl-org/SDL_shadercross).

## Prerequisites

- **Git** (with submodule support)
- **CMake**
- **glslang** — provides `glslangValidator` for HLSL → SPIR-V
- **SPIRV-Cross** — required by SDL_shadercross (on macOS, often installed via Homebrew as `spirv-cross`)

On macOS with Homebrew:

```bash
brew install cmake glslang spirv-cross
```

## Building shadercross

This repo vendors SDL_shadercross as a Git submodule. After cloning, initialize and fetch it:

```bash
git clone git@github.com:jawaidbazyar2/shaders.git
cd shaders
git submodule update --init --recursive
```

If you already cloned without `--recurse-submodules`:

```bash
git submodule update --init --recursive
```

Then build the `shadercross` CLI into `bin/`:

```bash
./build-shadercross.sh
```

The script configures SDL_shadercross with CMake (static CLI, no DXC), builds it, and copies `shadercross` to `bin/shadercross`. The CMake prefix path in the script assumes Homebrew at `/opt/homebrew`; edit `build-shadercross.sh` if your dependencies live elsewhere.

You only need to run this once, or again after updating the submodule.

## Compiling shaders

With `shadercross` built and `glslangValidator` on your `PATH`:

```bash
make
```

This compiles `crt.frag.hlsl` → SPIR-V → `crt.frag.metal`, then runs the `deploy` target.

## Makefile configuration

The Makefile is set up for a specific local environment. You will likely need to edit it before `make` works end-to-end:

| Variable | Purpose |
|----------|---------|
| `GLSLANG` | Path or name of the glslang validator binary (default: `glslangValidator`) |
| `SHADERCROSS` | Path to the `shadercross` binary (default: `bin/shadercross`) |
| `INSTALL_DIR` | Destination directory for the `deploy` target — **change this** to wherever you want `.hlsl` and `.metal` files copied |

The default `INSTALL_DIR` points at a personal project path and should be updated to match your setup. If you do not want automatic deployment, remove or adjust the `deploy` dependency in the `all` target.

## Layout

```
bin/                  shadercross CLI (built, gitignored)
build/                intermediate SPIR-V files (gitignored)
SDL_shadercross/      submodule source (gitignored build dir inside)
*.frag.hlsl           HLSL source
*.frag.metal          generated Metal output
```
