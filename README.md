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

The two Dawn Tint transforms that jointly trigger the bug are visible in the MSL Dawn emits (captured via `dump_shaders`).

With `disable_polyfills_on_integer_div_and_mod` (PASS):

```metal
uint const v = scale_vals[tint_div_u32(is, 4u)];
```

Default, both transforms active (FAIL):

```metal
uint const v = scale_vals[min(tint_div_u32(is, 4u), 2u)];
```

- `tint_div_u32(is, 4u)` is Dawn's div/mod polyfill (with a div-by-zero guard).
- `min(..., 2u)` is Dawn's robustness clamp on a thread-local array index.

Three conditions are jointly necessary — removing any one makes the bug disappear:

1. **Function-call-wrapped division.** The polyfill call hides the value range from the GPU backend. A plain `is / 4u` is handled correctly.
2. **`min(..., constant)` on a thread-local array index.** Robustness supplies this.
3. **Enough surrounding kernel complexity.** Empirically a ≥256-byte by-value array parameter that gets inlined; `__attribute__((noinline))` on that helper alone is enough to make the bug disappear (Test 3 above).

## Pipeline walkthrough

Traces the shader from WGSL down to the point at which the GPU produces wrong output. At every stage the intermediate representation is correct; the divergence is in the final GPU code-generation step inside Apple's Metal compiler.

```
  Stage 1:   WGSL (shader author)                    mul_mat_reg_tile_q4_K_f32_exact.wgsl
                 │
                 │   Tint (inside Dawn) — two relevant transforms:
                 │     • integer div/mod polyfill  → a / b becomes
                 │                                    tint_div_u32(a, b) (function call
                 │                                    with a div-by-zero guard).
                 │     • robustness                → thread-local array access
                 │                                    arr[i] becomes arr[min(i, N-1)].
                 │
  Stage 2:   MSL (Dawn's output, handed to Metal)    analysis/msl/*.metal
                 │
                 │   xcrun metal -S     (Apple Clang MSL frontend → LLVM IR text)
                 │   xcrun metal -c     (same, emits AIR bitcode)
                 │
  Stage 3:   LLVM IR / AIR bitcode                   analysis/llvm_ir/*.ll
                 │
                 │   xcrun metallib     (links AIR into a .metallib, or
                 │                       [MTLDevice newLibraryWithSource:] does
                 │                       the MSL→AIR→metallib pipeline in-process)
                 │                       → then Apple's closed-source
                 │                         AIR → GPU code generator
                 │
  Stage 4:   GPU machine code, then kernel dispatch   debug = {0xdeadbeef, 0, 0, 0}
```

### Prerequisites

```bash
xcodebuild -downloadComponent MetalToolchain

xcrun -f metal
xcrun -f air-opt
xcrun -f air-objdump
xcrun -f metallib
xcrun metal --version
```

For Stage 1 → 2 you also need Chrome and Python 3.

### Stage 1: WGSL source

[`mul_mat_reg_tile_q4_K_f32_exact.wgsl`](mul_mat_reg_tile_q4_K_f32_exact.wgsl). The interesting line inside the `k_outer` loop:

```wgsl
let is = k_outer / 32u;
let sc = (scale_vals[is / 4u] >> ((is % 4u) * 8u)) & 0xFFu;
```

With `k_outer ∈ {0, 32, 64}`, `is ∈ {0, 1, 2}`, and `is / 4u` is always `0`. The expected values of `sc` are the three low bytes of `src0[0]` = `0x04030201`: `1, 2, 3`.

### Stage 1 → 2: WGSL → MSL via Dawn

Dawn ships an undocumented device-creation toggle `dump_shaders` that prints the generated MSL to stderr. Pair it with `disable_symbol_renaming` so the kernel name stays human-readable, and combine with `disable_robustness` / `disable_polyfills_on_integer_div_and_mod` to capture each of the four toggle configurations.

```bash
cd /path/to/dawn-metal-issue
python3 -m http.server 8000
```

```bash
TOGGLES=dump_shaders,disable_symbol_renaming

rm -rf /tmp/chrome_profile
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --user-data-dir=/tmp/chrome_profile \
  --enable-logging=stderr --v=1 \
  --enable-dawn-features=$TOGGLES \
  http://localhost:8000/ 2> /tmp/chrome.log

awk '/\/\* Dumped generated MSL \*\//{flag=1; next}
     flag && (/^\[[0-9]+/ || /^", source:/){flag=0}
     flag' /tmp/chrome.log > /tmp/default.metal
```

Swap `$TOGGLES` to capture each of the four configurations below. All four outputs are committed in [`analysis/msl/`](analysis/msl/).

| File | `disable_robustness` | `disable_polyfills_on_integer_div_and_mod` | Runtime |
|---|---|---|---|
| [`analysis/msl/default.metal`](analysis/msl/default.metal) | off (default) | off (default) | **FAIL** |
| [`analysis/msl/robustness_off.metal`](analysis/msl/robustness_off.metal) | **on** | off | PASS |
| [`analysis/msl/polyfill_off.metal`](analysis/msl/polyfill_off.metal) | off | **on** | PASS |
| [`analysis/msl/both_off.metal`](analysis/msl/both_off.metal) | **on** | **on** | PASS |

The diff [`analysis/msl/default_vs_robustness_off.diff`](analysis/msl/default_vs_robustness_off.diff) isolates what robustness adds on top of the polyfill-only MSL. The polyfill supplies the function-call opacity (`tint_div_u32`); robustness supplies the `min(..., 2u)` clamp. Either without the other is handled correctly by the GPU backend.

### Stage 2 → 3: MSL → LLVM IR / AIR bitcode via `xcrun metal`

`xcrun metal` is Apple's Clang-based MSL frontend. It produces LLVM IR text with `-S` and AIR bitcode (a flavour of LLVM bitcode) with `-c`.

```bash
cd analysis

xcrun metal -S msl/default.metal         -o /tmp/default.ll
xcrun metal -S msl/robustness_off.metal  -o /tmp/robustness_off.ll

xcrun metal -O0 -S msl/default.metal -o /tmp/default_O0.ll
xcrun metal -Os -S msl/default.metal -o /tmp/default_Os.ll

xcrun metal -c msl/default.metal -o /tmp/default.air

xcrun air-opt -S /tmp/default.air -o /tmp/default_from_air.ll

xcrun air-objdump -d /tmp/default.air | less

diff -u /tmp/robustness_off.ll /tmp/default.ll | less
```

The committed `.ll` files in [`analysis/llvm_ir/`](analysis/llvm_ir/) were produced by exactly `xcrun metal -S` on the corresponding `msl/*.metal`:

| File | Produced from | Runtime |
|---|---|---|
| [`analysis/llvm_ir/default.ll`](analysis/llvm_ir/default.ll) | `msl/default.metal` | FAIL |
| [`analysis/llvm_ir/robustness_off.ll`](analysis/llvm_ir/robustness_off.ll) | `msl/robustness_off.metal` | PASS |

The MSL `min(x, 2u)` lowers to the `@air.min.u.i32` GPU intrinsic. The failing kernel has 8 uses of it (one per byte-extraction path after unrolling); the passing kernel has 0. The full diff is in [`analysis/llvm_ir/default_vs_robustness_off.diff`](analysis/llvm_ir/default_vs_robustness_off.diff). Triggering sequence in the failing IR:

```llvm
%38 = lshr i32 %25, 7
%39 = tail call i32 @air.min.u.i32(i32 %38, i32 2)
%40 = zext i32 %39 to i64
%41 = getelementptr inbounds ..., i64 %40
%42 = load i32, i32* %41, align 4
```

The IR is semantically correct: `air.min.u.i32(0, 2)` is `0`, so this should load `scale_vals[0]` = `src0[0]` = `0x04030201`.

#### Byte-identical IR, different GPU output

[`analysis/llvm_ir/inline_storeval.ll`](analysis/llvm_ir/inline_storeval.ll) (FAIL) and [`analysis/llvm_ir/noinline_storeval.ll`](analysis/llvm_ir/noinline_storeval.ll) (PASS) come from two MSL kernels that differ only in an `__attribute__((noinline))` marker on `store_val` (a helper unrelated to the byte extraction). The two shader variants are `shader_buggy` and `shader_noinline_storeval` inside [`minimal_reproducer.mm`](minimal_reproducer.mm) at the repo root.

The full diff [`analysis/llvm_ir/inline_vs_noinline.diff`](analysis/llvm_ir/inline_vs_noinline.diff) is three source-filename lines and one attribute flag:

```diff
< ; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
> ; Function Attrs: mustprogress nofree noinline nosync nounwind readnone willreturn
```

The kernel body, including the `air.min.u.i32` call and the load it feeds, is line-for-line identical. The GPU nonetheless produces `{0, 0, 0}` for one and `{1, 2, 3}` for the other. This places the bug strictly downstream of LLVM IR — inside Apple's AIR→GPU code generator.

#### Stepping through AIR-level passes

The `air-opt` tool is Apple's equivalent of `opt` — it runs LLVM passes (including their GPU-specific ones) on AIR bitcode.

```bash
xcrun air-opt -S --passes='sroa' /tmp/default.air -o /tmp/after_sroa.ll

xcrun air-opt --passes='default<O2>' --print-changed \
  /tmp/default.air -o /dev/null 2>&1 | less
```

### Stage 3 → 4: LLVM IR / AIR → GPU machine code → dispatch

Apple's GPU code generator is proprietary and not observable from the command line. There are two ways to feed AIR through it.

Offline — link AIR into a `.metallib`; Metal loads this at runtime and runs the GPU backend on it:

```bash
xcrun metal -c analysis/msl/default.metal -o /tmp/default.air
xcrun metallib /tmp/default.air -o /tmp/default.metallib
file /tmp/default.metallib
```

In-process — `[MTLDevice newLibraryWithSource:]` takes MSL text, runs the whole MSL → AIR → metallib → GPU-codegen pipeline, and hands you back a `MTLLibrary`. This is the path that both Dawn and the standalone host ([`minimal_reproducer.mm`](minimal_reproducer.mm)) use to reach the bug.
