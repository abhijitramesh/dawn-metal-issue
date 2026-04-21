# Potential Dawn/Metal shader bug

## Issue

The shader in `mul_mat_reg_tile_q4_K_f32_exact.wgsl` reads three fixed `u32` words from a storage buffer and extracts bytes from them inside a small loop.

Expected debug output is:

- `dbg[0] = 0xdeadbeef`
- `dbg[1] = 1`
- `dbg[2] = 2`
- `dbg[3] = 3`

Observed on Apple Metal via Dawn:

- default settings: fails, `dbg[1..3] = 0`
- with `disable_robustness`: passes
- with `disable_polyfills_on_integer_div_and_mod`: passes

So either of those Dawn toggles is sufficient to make the repro pass.

## Browser Repro

Serve this directory over HTTP and open:

- `index.html`

Example:

```bash
python3 -m http.server 8000
```

Then open:

- `http://localhost:8000/`

The page prints expected and actual debug values. Testing shows this fails on Chrome on Apple Silicon, but passes on Safari.

## Native Runner

This directory also contains a small Dawn-based native runner in `run-repro.cpp`.

Build it directly from this subdirectory:

```bash
cmake -S . -B build
cmake --build build --target webgpu-repro-runner
```

Run:

```bash
./build/webgpu-repro-runner --shader mul_mat_reg_tile_q4_K_f32_exact.wgsl
```

Useful toggle variants:

```bash
./build/webgpu-repro-runner --shader mul_mat_reg_tile_q4_K_f32_exact.wgsl --disable-robustness
./build/webgpu-repro-runner --shader mul_mat_reg_tile_q4_K_f32_exact.wgsl --disable-polyfill-divmod
./build/webgpu-repro-runner --shader mul_mat_reg_tile_q4_K_f32_exact.wgsl --disable-robustness --disable-polyfill-divmod
```

If Dawn is not discoverable via CMake:

```bash
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/dawn/install
```

## Metal-only reproducer

`minimal_reproducer.mm` is a standalone Objective-C++ host that builds three MSL kernels with `[MTLDevice newLibraryWithSource:]` — no Dawn, no WebGPU. It mimics the MSL that Tint emits for the WGSL above and reproduces the same wrong output, which localises the bug downstream of Dawn.

Build and run:

```bash
xcrun clang++ -framework Metal -framework Foundation \
  minimal_reproducer.mm -o minimal_reproducer
./minimal_reproducer
```

Expected on affected Metal versions:

- Test 1 (Dawn-shaped MSL): **FAIL**, `dbg[1..3] = 0`
- Test 2 (same kernel, no robustness `min()` on the array index): **PASS**
- Test 3 (same as Test 1, plus `__attribute__((noinline))` on an unrelated helper): **PASS**

## Root cause

The two Dawn Tint transforms that jointly trigger the bug are visible in the MSL Dawn emits (captured via `dump_shaders`). The relevant line:

```metal
// disable_polyfill_divmod only — PASS:
uint const v = scale_vals[tint_div_u32(is, 4u)];

// default (both transforms on) — FAIL:
uint const v = scale_vals[min(tint_div_u32(is, 4u), 2u)];
```

- `tint_div_u32(is, 4u)` is Dawn's div/mod polyfill (with a div-by-zero guard).
- `min(..., 2u)` is Dawn's robustness clamp on a thread-local array index.

Three conditions are jointly necessary — removing any one makes the bug disappear:

1. **Function-call-wrapped division.** The polyfill call hides the value range from the GPU backend. A plain `is / 4u` is handled correctly.
2. **`min(..., constant)` on a thread-local array index.** Robustness supplies this.
3. **Enough surrounding kernel complexity.** Empirically a ≥256-byte by-value array parameter that gets inlined; `__attribute__((noinline))` on that helper alone is enough to make the bug disappear (Test 3 above).
