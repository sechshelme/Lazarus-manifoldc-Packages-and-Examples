# Lazarus / Free Pascal Bindings for ManifoldC

Free Pascal and Lazarus bindings for the C-API (`manifoldc`) of the [Manifold](https://github.com/elalish/manifold) geometry library for generating and processing 3D manifold meshes.

## Overview

This repository provides a ready-to-use Lazarus package (`fp_manifold_package.lpk`), Pascal header translations, an object-oriented wrapper, and several practical examples.

### Repository Structure

```text
Package/manifoldc_3.5.5/
├── C-include/              # Original C headers (manifoldc.h, types.h) & reference diff
├── Examples/               # Sample projects for Lazarus (actively expanded)
├── fp_manifoldc.pas        # Low-level C-API bindings for libmanifoldc
├── fp_manifold_obj.pas     # High-level Object Pascal wrapper classes
├── fp_manifold_package.lpk # Lazarus package file
└── copyright.md            # License and copyright details
```

## Prerequisites

1. **Free Pascal & Lazarus:** Installed and configured on your system.
2. **Manifold C Library (`libmanifoldc`):** The compiled shared library (`libmanifoldc.so` on Linux, `manifoldc.dll` on Windows, or `libmanifoldc.dylib` on macOS) for **Manifold v3.5.5** must be installed on your system or placed in your application's library search path.

## Installation in Lazarus

1. Open Lazarus.
2. Go to **Package** → **Open Package File (.lpk)...** in the top menu.
3. Navigate to `Package/manifoldc_3.5.5/fp_manifold_package.lpk` and open it.
4. Click **Compile** in the package window to verify everything builds cleanly.
5. *(Optional)* Click **Use** → **Add to Project** to include the package in your current Lazarus project, or simply add the package as a dependency in your Project Inspector.

## Running the Examples

1. Open any `.lpi` project file inside `Package/manifoldc_3.5.5/Examples/`.
2. Ensure the `libmanifoldc` shared library is accessible by the linker/runtime.
3. Press **F9** (Run) in Lazarus to compile and execute the example.

## License

Please refer to `Package/manifoldc_3.5.5/copyright.md` for licensing terms regarding the Pascal bindings and the underlying Manifold library.

