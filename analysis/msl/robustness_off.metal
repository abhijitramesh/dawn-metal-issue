#ifdef __clang__
                    #pragma clang diagnostic ignored "-Wall"
                    #endif
                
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

struct tint_immediate_data_struct {
  tint_array<uint4, 1> tint_storage_buffer_sizes;
};

struct tint_module_vars_struct {
  device tint_array<uint, 1>* src0;
  device tint_array<float, 1>* dst;
  device tint_array<uint, 1>* debug_out;
  const constant tint_immediate_data_struct* tint_immediate_data;
};

float store_val(tint_array<tint_array<float, 8>, 8> acc, uint tn, uint tm) {
  return acc[tm][tn];
}

uint tint_mod_u32(uint lhs, uint rhs) {
  return (lhs - ((lhs / select(rhs, 1u, (rhs == 0u))) * select(rhs, 1u, (rhs == 0u))));
}

uint tint_div_u32(uint lhs, uint rhs) {
  return (lhs / select(rhs, 1u, (rhs == 0u)));
}

[[max_total_threads_per_threadgroup(1)]]
kernel void dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374(device tint_array<uint, 1>* src0 [[buffer(0)]], device tint_array<float, 1>* dst [[buffer(1)]], device tint_array<uint, 1>* debug_out [[buffer(2)]]) {
  tint_module_vars_struct const tint_module_vars = tint_module_vars_struct{.src0=src0, .dst=dst, .debug_out=debug_out};
  (*tint_module_vars.debug_out)[0] = 3735928559u;
  {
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
          scale_vals[i] = (*tint_module_vars.src0)[i];
          {
            i = (i + 1u);
          }
          continue;
        }
      }
      uint const is = tint_div_u32(k_outer, 32u);
      uint const v_1 = scale_vals[tint_div_u32(is, 4u)];
      uint const sc = ((v_1 >> ((tint_mod_u32(is, 4u) * 8u) & 31u)) & 255u);
      (*tint_module_vars.debug_out)[(1u + is)] = sc;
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
          (*tint_module_vars.dst)[dst_idx] = store_val(acc, tn, tm);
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
