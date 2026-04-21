#import <Metal/Metal.h>
#import <Foundation/Foundation.h>
#include <stdio.h>

static const char* shader_buggy = R"(
#pragma METAL fp math_mode(relaxed)
#include <metal_stdlib>
using namespace metal;

template<typename T, size_t N>
struct tint_array {
  const constant T& operator[](size_t i) const constant { return elements[i]; }
  device T& operator[](size_t i) device { return elements[i]; }
  const device T& operator[](size_t i) const device { return elements[i]; }
  thread T& operator[](size_t i) thread { return elements[i]; }
  const thread T& operator[](size_t i) const thread { return elements[i]; }
  threadgroup T& operator[](size_t i) threadgroup { return elements[i]; }
  const threadgroup T& operator[](size_t i) const threadgroup { return elements[i]; }
  T elements[N];
};

uint tint_div_u32(uint lhs, uint rhs) {
  return (lhs / select(rhs, 1u, (rhs == 0u)));
}

uint tint_mod_u32(uint lhs, uint rhs) {
  return (lhs - ((lhs / select(rhs, 1u, (rhs == 0u))) * select(rhs, 1u, (rhs == 0u))));
}

float store_val(tint_array<tint_array<float, 8>, 8> acc, uint tn, uint tm) {
  return acc[min(tm, 7u)][min(tn, 7u)];
}

[[max_total_threads_per_threadgroup(1)]]
kernel void test_kernel(
    device uint*  src0      [[buffer(0)]],
    device float* dst       [[buffer(1)]],
    device uint*  debug_out [[buffer(2)]])
{
  debug_out[0] = 3735928559u;  // 0xdeadbeef sentinel
  {
    uint2 tint_loop_idx = uint2(4294967295u);
    uint k_outer = 0u;
    while(true) {
      if (all((tint_loop_idx == uint2(0u)))) {
        break;
      }
      if ((k_outer < 96u)) {
      } else {
        break;
      }
      tint_array<uint, 3> scale_vals = {};
      {
        uint i = 0u;
        while(true) {
          if ((i < 3u)) {
          } else {
            break;
          }
          scale_vals[i] = src0[i];
          {
            i = (i + 1u);
          }
          continue;
        }
      }
      uint const is = tint_div_u32(k_outer, 32u);
      uint const v_2 = scale_vals[min(tint_div_u32(is, 4u), 2u)];
      uint const sc = ((v_2 >> ((tint_mod_u32(is, 4u) * 8u) & 31u)) & 255u);
      debug_out[(1u + is)] = sc;
      {
        uint const tint_low_inc = (tint_loop_idx.x - 1u);
        tint_loop_idx.x = tint_low_inc;
        uint const tint_carry = uint((tint_low_inc == 4294967295u));
        tint_loop_idx.y = (tint_loop_idx.y - tint_carry);
        k_outer = (k_outer + 32u);
      }
      continue;
    }
  }
  tint_array<tint_array<float, 8>, 8> acc = {};
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 8u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 8u)) {
          } else {
            break;
          }
          acc[tm][tn] = 1.0f;
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 2u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 4u)) {
          } else {
            break;
          }
          uint const dst_idx = (tn + tm);
          dst[dst_idx] = store_val(acc, tn, tm);
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
}
)";


static const char* shader_working = R"(
#pragma METAL fp math_mode(relaxed)
#include <metal_stdlib>
using namespace metal;

template<typename T, size_t N>
struct tint_array {
  const constant T& operator[](size_t i) const constant { return elements[i]; }
  device T& operator[](size_t i) device { return elements[i]; }
  const device T& operator[](size_t i) const device { return elements[i]; }
  thread T& operator[](size_t i) thread { return elements[i]; }
  const thread T& operator[](size_t i) const thread { return elements[i]; }
  threadgroup T& operator[](size_t i) threadgroup { return elements[i]; }
  const threadgroup T& operator[](size_t i) const threadgroup { return elements[i]; }
  T elements[N];
};

uint tint_div_u32(uint lhs, uint rhs) {
  return (lhs / select(rhs, 1u, (rhs == 0u)));
}

uint tint_mod_u32(uint lhs, uint rhs) {
  return (lhs - ((lhs / select(rhs, 1u, (rhs == 0u))) * select(rhs, 1u, (rhs == 0u))));
}

float store_val(tint_array<tint_array<float, 8>, 8> acc, uint tn, uint tm) {
  return acc[tm][tn];
}

[[max_total_threads_per_threadgroup(1)]]
kernel void test_kernel(
    device uint*  src0      [[buffer(0)]],
    device float* dst       [[buffer(1)]],
    device uint*  debug_out [[buffer(2)]])
{
  debug_out[0] = 3735928559u;
  {
    // Simple loop — no uint2 carry arithmetic
    uint k_outer = 0u;
    while(true) {
      if ((k_outer < 96u)) {
      } else {
        break;
      }
      tint_array<uint, 3> scale_vals = {};
      {
        uint i = 0u;
        while(true) {
          if ((i < 3u)) {
          } else {
            break;
          }
          scale_vals[i] = src0[i];
          {
            i = (i + 1u);
          }
          continue;
        }
      }
      uint const is = tint_div_u32(k_outer, 32u);
      // NO min() — just tint_div_u32(is, 4u) directly as array index
      uint const v_1 = scale_vals[tint_div_u32(is, 4u)];
      uint const sc = ((v_1 >> ((tint_mod_u32(is, 4u) * 8u) & 31u)) & 255u);
      debug_out[(1u + is)] = sc;
      {
        k_outer = (k_outer + 32u);
      }
      continue;
    }
  }
  tint_array<tint_array<float, 8>, 8> acc = {};
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 8u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 8u)) {
          } else {
            break;
          }
          acc[tm][tn] = 1.0f;
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 2u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 4u)) {
          } else {
            break;
          }
          uint const dst_idx = (tn + tm);
          dst[dst_idx] = store_val(acc, tn, tm);
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
}
)";


static const char* shader_noinline_storeval = R"(
#pragma METAL fp math_mode(relaxed)
#include <metal_stdlib>
using namespace metal;

template<typename T, size_t N>
struct tint_array {
  const constant T& operator[](size_t i) const constant { return elements[i]; }
  device T& operator[](size_t i) device { return elements[i]; }
  const device T& operator[](size_t i) const device { return elements[i]; }
  thread T& operator[](size_t i) thread { return elements[i]; }
  const thread T& operator[](size_t i) const thread { return elements[i]; }
  threadgroup T& operator[](size_t i) threadgroup { return elements[i]; }
  const threadgroup T& operator[](size_t i) const threadgroup { return elements[i]; }
  T elements[N];
};

uint tint_div_u32(uint lhs, uint rhs) {
  return (lhs / select(rhs, 1u, (rhs == 0u)));
}

uint tint_mod_u32(uint lhs, uint rhs) {
  return (lhs - ((lhs / select(rhs, 1u, (rhs == 0u))) * select(rhs, 1u, (rhs == 0u))));
}

__attribute__((noinline))
float store_val(tint_array<tint_array<float, 8>, 8> acc, uint tn, uint tm) {
  return acc[min(tm, 7u)][min(tn, 7u)];
}

[[max_total_threads_per_threadgroup(1)]]
kernel void test_kernel(
    device uint*  src0      [[buffer(0)]],
    device float* dst       [[buffer(1)]],
    device uint*  debug_out [[buffer(2)]])
{
  debug_out[0] = 3735928559u;
  {
    uint2 tint_loop_idx = uint2(4294967295u);
    uint k_outer = 0u;
    while(true) {
      if (all((tint_loop_idx == uint2(0u)))) {
        break;
      }
      if ((k_outer < 96u)) {
      } else {
        break;
      }
      tint_array<uint, 3> scale_vals = {};
      {
        uint i = 0u;
        while(true) {
          if ((i < 3u)) {
          } else {
            break;
          }
          scale_vals[i] = src0[i];
          {
            i = (i + 1u);
          }
          continue;
        }
      }
      uint const is = tint_div_u32(k_outer, 32u);
      uint const v_2 = scale_vals[min(tint_div_u32(is, 4u), 2u)];
      uint const sc = ((v_2 >> ((tint_mod_u32(is, 4u) * 8u) & 31u)) & 255u);
      debug_out[(1u + is)] = sc;
      {
        uint const tint_low_inc = (tint_loop_idx.x - 1u);
        tint_loop_idx.x = tint_low_inc;
        uint const tint_carry = uint((tint_low_inc == 4294967295u));
        tint_loop_idx.y = (tint_loop_idx.y - tint_carry);
        k_outer = (k_outer + 32u);
      }
      continue;
    }
  }
  tint_array<tint_array<float, 8>, 8> acc = {};
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 8u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 8u)) {
          } else {
            break;
          }
          acc[tm][tn] = 1.0f;
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
  {
    uint tn = 0u;
    while(true) {
      if ((tn < 2u)) {
      } else {
        break;
      }
      {
        uint tm = 0u;
        while(true) {
          if ((tm < 4u)) {
          } else {
            break;
          }
          uint const dst_idx = (tn + tm);
          dst[dst_idx] = store_val(acc, tn, tm);
          {
            tm = (tm + 1u);
          }
          continue;
        }
      }
      {
        tn = (tn + 1u);
      }
      continue;
    }
  }
}
)";


int run_test(id<MTLDevice> device, const char* msl, const char* label) {
    NSError* err = nil;
    NSString* src = [NSString stringWithUTF8String:msl];
    MTLCompileOptions* opts = [MTLCompileOptions new];
    id<MTLLibrary> lib = [device newLibraryWithSource:src options:opts error:&err];
    if (!lib) {
        fprintf(stderr, "[%s] Compile error: %s\n", label, [[err description] UTF8String]);
        return -1;
    }

    id<MTLFunction> fn = [lib newFunctionWithName:@"test_kernel"];
    if (!fn) { fprintf(stderr, "[%s] Kernel not found\n", label); return -1; }

    id<MTLComputePipelineState> pso = [device newComputePipelineStateWithFunction:fn error:&err];
    if (!pso) { fprintf(stderr, "[%s] PSO error: %s\n", label, [[err description] UTF8String]); return -1; }

    uint32_t src_data[3] = { 0x04030201u, 0x08070605u, 0x0c0b0a09u };
    float    dst_data[8] = {0};
    uint32_t dbg_data[4] = {0};

    id<MTLBuffer> src_buf = [device newBufferWithBytes:src_data length:sizeof(src_data)
                              options:MTLResourceStorageModeShared];
    id<MTLBuffer> dst_buf = [device newBufferWithBytes:dst_data length:sizeof(dst_data)
                              options:MTLResourceStorageModeShared];
    id<MTLBuffer> dbg_buf = [device newBufferWithBytes:dbg_data length:sizeof(dbg_data)
                              options:MTLResourceStorageModeShared];

    id<MTLCommandQueue> queue = [device newCommandQueue];
    id<MTLCommandBuffer> cmd  = [queue commandBuffer];
    id<MTLComputeCommandEncoder> enc = [cmd computeCommandEncoder];
    [enc setComputePipelineState:pso];
    [enc setBuffer:src_buf offset:0 atIndex:0];
    [enc setBuffer:dst_buf offset:0 atIndex:1];
    [enc setBuffer:dbg_buf offset:0 atIndex:2];
    [enc dispatchThreadgroups:MTLSizeMake(1,1,1) threadsPerThreadgroup:MTLSizeMake(1,1,1)];
    [enc endEncoding];
    [cmd commit];
    [cmd waitUntilCompleted];

    uint32_t* out = (uint32_t*)[dbg_buf contents];
    bool pass = (out[0] == 0xdeadbeef && out[1] == 1 && out[2] == 2 && out[3] == 3);
    printf("  [%-55s] debug = {0x%08x, %u, %u, %u}  %s\n",
           label, out[0], out[1], out[2], out[3], pass ? "PASS" : "**FAIL**");
    return pass ? 0 : 1;
}

int main() {
    id<MTLDevice> device = MTLCreateSystemDefaultDevice();

    printf("Metal GPU Backend Miscompilation — Standalone Reproducer\n");
    printf("=========================================================\n\n");
    printf("Device:  %s\n", [[device name] UTF8String]);
    printf("macOS:   ");  fflush(stdout);  system("sw_vers -productVersion");
    printf("Metal:   ");  fflush(stdout);  system("xcrun metal --version 2>&1 | head -1");
    printf("\n");
    printf("Input:   3 u32 words {0x04030201, 0x08070605, 0x0c0b0a09}\n");
    printf("Expect:  debug = {0xdeadbeef, 1, 2, 3}\n\n");

    printf("Test 1: Buggy MSL (min + uint2 loop + by-value struct)\n");
    printf("  Has min(tint_div_u32(is,4u), 2u) as array index,\n");
    printf("  uint2 carry-arithmetic loop, and store_val taking 256-byte struct by value.\n");
    run_test(device, shader_buggy, "BUGGY: min(func(), bound) + uint2 loop + inlined by-val");

    printf("\nTest 2: Working MSL (no min, simple loop)\n");
    printf("  Same logic but without min() on array index and without uint2 loop.\n");
    printf("  This is the MSL generated when Dawn's robustness transform is disabled.\n");
    run_test(device, shader_working, "WORKING: no min() + simple loop");

    printf("\nTest 3: Same as buggy, but store_val marked __attribute__((noinline))\n");
    printf("  LLVM IR for the kernel is BYTE-IDENTICAL to Test 1.\n");
    printf("  Only the noinline attribute on store_val differs.\n");
    printf("  This proves the bug is in the GPU backend, not in LLVM passes.\n");
    run_test(device, shader_noinline_storeval, "BUGGY + noinline store_val (identical LLVM IR)");

    printf("\n");
    printf("If Test 1 fails but Tests 2 and 3 pass, this confirms a GPU backend\n");
    printf("miscompilation bug.  The LLVM IR is correct in all cases — the bug is\n");
    printf("in the AIR-to-GPU-machine-code translation stage.\n");

    return 0;
}
