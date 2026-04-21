; ModuleID = '/tmp/metal_test/msl_noinline_storeval.metal'
source_filename = "/tmp/metal_test/msl_noinline_storeval.metal"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v28-apple-macosx26.0.0"

%struct.tint_array.0 = type { [8 x float] }
%struct.tint_array = type { [8 x %struct.tint_array.0] }
%struct.tint_array.2 = type { [1 x float] }
%struct.tint_array.1 = type { [1 x i32] }
%struct.tint_immediate_data_struct = type { %struct.tint_array.3 }
%struct.tint_array.3 = type { [1 x <4 x i32>] }
%struct.tint_array.4 = type { [3 x i32] }

; Function Attrs: mustprogress nofree noinline nosync nounwind readnone willreturn
define float @_Z9store_val10tint_arrayIS_IfLm8EELm8EEjj([8 x %struct.tint_array.0] %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = alloca %struct.tint_array, align 4
  %5 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 0
  %6 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 0
  store float %5, float* %6, align 4
  %7 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 1
  %8 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 1
  store float %7, float* %8, align 4
  %9 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 2
  %10 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 2
  store float %9, float* %10, align 4
  %11 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 3
  %12 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 3
  store float %11, float* %12, align 4
  %13 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 4
  %14 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 4
  store float %13, float* %14, align 4
  %15 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 5
  %16 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 5
  store float %15, float* %16, align 4
  %17 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 6
  %18 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 6
  store float %17, float* %18, align 4
  %19 = extractvalue [8 x %struct.tint_array.0] %0, 0, 0, 7
  %20 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 7
  store float %19, float* %20, align 4
  %21 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 0
  %22 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 0
  store float %21, float* %22, align 4
  %23 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 1
  %24 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 1
  store float %23, float* %24, align 4
  %25 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 2
  %26 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 2
  store float %25, float* %26, align 4
  %27 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 3
  %28 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 3
  store float %27, float* %28, align 4
  %29 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 4
  %30 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 4
  store float %29, float* %30, align 4
  %31 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 5
  %32 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 5
  store float %31, float* %32, align 4
  %33 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 6
  %34 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 6
  store float %33, float* %34, align 4
  %35 = extractvalue [8 x %struct.tint_array.0] %0, 1, 0, 7
  %36 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 7
  store float %35, float* %36, align 4
  %37 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 0
  %38 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 0
  store float %37, float* %38, align 4
  %39 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 1
  %40 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 1
  store float %39, float* %40, align 4
  %41 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 2
  %42 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 2
  store float %41, float* %42, align 4
  %43 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 3
  %44 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 3
  store float %43, float* %44, align 4
  %45 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 4
  %46 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 4
  store float %45, float* %46, align 4
  %47 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 5
  %48 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 5
  store float %47, float* %48, align 4
  %49 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 6
  %50 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 6
  store float %49, float* %50, align 4
  %51 = extractvalue [8 x %struct.tint_array.0] %0, 2, 0, 7
  %52 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 7
  store float %51, float* %52, align 4
  %53 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 0
  %54 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 0
  store float %53, float* %54, align 4
  %55 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 1
  %56 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 1
  store float %55, float* %56, align 4
  %57 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 2
  %58 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 2
  store float %57, float* %58, align 4
  %59 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 3
  %60 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 3
  store float %59, float* %60, align 4
  %61 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 4
  %62 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 4
  store float %61, float* %62, align 4
  %63 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 5
  %64 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 5
  store float %63, float* %64, align 4
  %65 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 6
  %66 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 6
  store float %65, float* %66, align 4
  %67 = extractvalue [8 x %struct.tint_array.0] %0, 3, 0, 7
  %68 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 7
  store float %67, float* %68, align 4
  %69 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 0
  %70 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 0
  store float %69, float* %70, align 4
  %71 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 1
  %72 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 1
  store float %71, float* %72, align 4
  %73 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 2
  %74 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 2
  store float %73, float* %74, align 4
  %75 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 3
  %76 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 3
  store float %75, float* %76, align 4
  %77 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 4
  %78 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 4
  store float %77, float* %78, align 4
  %79 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 5
  %80 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 5
  store float %79, float* %80, align 4
  %81 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 6
  %82 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 6
  store float %81, float* %82, align 4
  %83 = extractvalue [8 x %struct.tint_array.0] %0, 4, 0, 7
  %84 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 7
  store float %83, float* %84, align 4
  %85 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 0
  %86 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 0
  store float %85, float* %86, align 4
  %87 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 1
  %88 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 1
  store float %87, float* %88, align 4
  %89 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 2
  %90 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 2
  store float %89, float* %90, align 4
  %91 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 3
  %92 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 3
  store float %91, float* %92, align 4
  %93 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 4
  %94 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 4
  store float %93, float* %94, align 4
  %95 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 5
  %96 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 5
  store float %95, float* %96, align 4
  %97 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 6
  %98 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 6
  store float %97, float* %98, align 4
  %99 = extractvalue [8 x %struct.tint_array.0] %0, 5, 0, 7
  %100 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 7
  store float %99, float* %100, align 4
  %101 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 0
  %102 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 0
  store float %101, float* %102, align 4
  %103 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 1
  %104 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 1
  store float %103, float* %104, align 4
  %105 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 2
  %106 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 2
  store float %105, float* %106, align 4
  %107 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 3
  %108 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 3
  store float %107, float* %108, align 4
  %109 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 4
  %110 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 4
  store float %109, float* %110, align 4
  %111 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 5
  %112 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 5
  store float %111, float* %112, align 4
  %113 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 6
  %114 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 6
  store float %113, float* %114, align 4
  %115 = extractvalue [8 x %struct.tint_array.0] %0, 6, 0, 7
  %116 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 7
  store float %115, float* %116, align 4
  %117 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 0
  %118 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 0
  store float %117, float* %118, align 4
  %119 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 1
  %120 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 1
  store float %119, float* %120, align 4
  %121 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 2
  %122 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 2
  store float %121, float* %122, align 4
  %123 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 3
  %124 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 3
  store float %123, float* %124, align 4
  %125 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 4
  %126 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 4
  store float %125, float* %126, align 4
  %127 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 5
  %128 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 5
  store float %127, float* %128, align 4
  %129 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 6
  %130 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 6
  store float %129, float* %130, align 4
  %131 = extractvalue [8 x %struct.tint_array.0] %0, 7, 0, 7
  %132 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 7
  store float %131, float* %132, align 4
  %133 = tail call i32 @air.min.u.i32(i32 %2, i32 7) #6
  %134 = zext i32 %133 to i64
  %135 = tail call i32 @air.min.u.i32(i32 %1, i32 7) #6
  %136 = zext i32 %135 to i64
  %137 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 %134, i32 0, i64 %136
  %138 = load float, float* %137, align 4, !tbaa !28
  ret float %138
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone willreturn
define i32 @_Z12tint_mod_u32jj(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 {
  %3 = icmp eq i32 %1, 0
  %4 = select i1 %3, i32 1, i32 %1
  %5 = urem i32 %0, %4
  ret i32 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone willreturn
define i32 @_Z12tint_div_u32jj(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 {
  %3 = icmp eq i32 %1, 0
  %4 = select i1 %3, i32 1, i32 %1
  %5 = udiv i32 %0, %4
  ret i32 %5
}

; Function Attrs: argmemonly convergent mustprogress nofree nosync nounwind
define void @dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374(%struct.tint_array.1 addrspace(1)* nocapture noundef readonly "air-buffer-no-alias" %0, %struct.tint_array.2 addrspace(1)* nocapture noundef writeonly "air-buffer-no-alias" %1, %struct.tint_array.1 addrspace(1)* nocapture noundef writeonly "air-buffer-no-alias" %2, %struct.tint_immediate_data_struct addrspace(2)* nocapture noundef readonly "air-buffer-no-alias" %3) local_unnamed_addr #2 {
  %5 = alloca %struct.tint_array.4, align 4
  %6 = alloca %struct.tint_array, align 4
  %7 = getelementptr inbounds %struct.tint_immediate_data_struct, %struct.tint_immediate_data_struct addrspace(2)* %3, i64 0, i32 0, i32 0, i64 0
  %8 = load <4 x i32>, <4 x i32> addrspace(2)* %7, align 16, !alias.scope !32, !noalias !35
  %9 = extractelement <4 x i32> %8, i64 2
  %10 = lshr i32 %9, 2
  %11 = extractelement <4 x i32> %8, i64 1
  %12 = lshr i32 %11, 2
  %13 = add nsw i32 %10, -1
  %14 = tail call i32 @air.min.u.i32(i32 0, i32 %13) #6
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %2, i64 0, i32 0, i64 %15
  store i32 -559038737, i32 addrspace(1)* %16, align 4, !tbaa !39, !alias.scope !41, !noalias !42
  %17 = tail call i1 @air.all.v2i1(<2 x i1> zeroinitializer) #6
  br i1 %17, label %64, label %18

18:                                               ; preds = %4
  %19 = extractelement <4 x i32> %8, i64 0
  %20 = lshr i32 %19, 2
  %21 = bitcast %struct.tint_array.4* %5 to i8*
  %22 = add nsw i32 %20, -1
  br label %23

23:                                               ; preds = %18, %36
  %24 = phi <2 x i32> [ <i32 -1, i32 -1>, %18 ], [ %57, %36 ]
  %25 = phi i32 [ 0, %18 ], [ %58, %36 ]
  call void @llvm.lifetime.start.p0i8(i64 12, i8* nonnull %21) #7
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(12) %21, i8 0, i64 12, i1 false)
  br label %26

26:                                               ; preds = %23, %26
  %27 = phi i32 [ 0, %23 ], [ %34, %26 ]
  %28 = tail call i32 @air.min.u.i32(i32 %27, i32 %22) #6
  %29 = zext i32 %28 to i64
  %30 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %0, i64 0, i32 0, i64 %29
  %31 = load i32, i32 addrspace(1)* %30, align 4, !tbaa !39, !alias.scope !43, !noalias !44
  %32 = zext i32 %27 to i64
  %33 = getelementptr inbounds %struct.tint_array.4, %struct.tint_array.4* %5, i64 0, i32 0, i64 %32
  store i32 %31, i32* %33, align 4, !tbaa !39
  %34 = add nuw nsw i32 %27, 1
  %35 = icmp eq i32 %34, 3
  br i1 %35, label %36, label %26, !llvm.loop !45

36:                                               ; preds = %26
  %37 = lshr exact i32 %25, 5
  %38 = lshr i32 %25, 7
  %39 = tail call i32 @air.min.u.i32(i32 %38, i32 2) #6
  %40 = zext i32 %39 to i64
  %41 = getelementptr inbounds %struct.tint_array.4, %struct.tint_array.4* %5, i64 0, i32 0, i64 %40
  %42 = load i32, i32* %41, align 4, !tbaa !39
  %43 = lshr exact i32 %25, 2
  %44 = lshr i32 %42, %43
  %45 = and i32 %44, 255
  %46 = add nuw nsw i32 %37, 1
  %47 = tail call i32 @air.min.u.i32(i32 %46, i32 %13) #6
  %48 = zext i32 %47 to i64
  %49 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %2, i64 0, i32 0, i64 %48
  store i32 %45, i32 addrspace(1)* %49, align 4, !tbaa !39, !alias.scope !41, !noalias !42
  %50 = extractelement <2 x i32> %24, i64 0
  %51 = add i32 %50, -1
  %52 = insertelement <2 x i32> poison, i32 %51, i64 0
  %53 = icmp eq i32 %50, 0
  %54 = sext i1 %53 to i32
  %55 = extractelement <2 x i32> %24, i64 1
  %56 = add i32 %55, %54
  %57 = insertelement <2 x i32> %52, i32 %56, i64 1
  %58 = add nuw nsw i32 %25, 32
  call void @llvm.lifetime.end.p0i8(i64 12, i8* nonnull %21) #7
  %59 = icmp eq <2 x i32> %57, zeroinitializer
  %60 = tail call i1 @air.all.v2i1(<2 x i1> %59) #6
  %61 = xor i1 %60, true
  %62 = icmp ult i32 %25, 64
  %63 = select i1 %61, i1 %62, i1 false
  br i1 %63, label %23, label %64

64:                                               ; preds = %36, %4
  %65 = bitcast %struct.tint_array* %6 to i8*
  call void @llvm.lifetime.start.p0i8(i64 256, i8* nonnull %65) #7
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(256) %65, i8 0, i64 256, i1 false)
  br label %66

66:                                               ; preds = %64, %269
  %67 = phi i32 [ 0, %64 ], [ %270, %269 ]
  %68 = zext i32 %67 to i64
  br label %263

69:                                               ; preds = %269
  %70 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 0
  %71 = load float, float* %70, align 4, !tbaa.struct !47
  %72 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 1
  %73 = load float, float* %72, align 4, !tbaa.struct !49
  %74 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 2
  %75 = load float, float* %74, align 4, !tbaa.struct !50
  %76 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 3
  %77 = load float, float* %76, align 4, !tbaa.struct !51
  %78 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 4
  %79 = load float, float* %78, align 4, !tbaa.struct !52
  %80 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 5
  %81 = load float, float* %80, align 4, !tbaa.struct !53
  %82 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 6
  %83 = load float, float* %82, align 4, !tbaa.struct !54
  %84 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 7
  %85 = load float, float* %84, align 4, !tbaa.struct !55
  %86 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 0
  %87 = load float, float* %86, align 4, !tbaa.struct !56
  %88 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 1
  %89 = load float, float* %88, align 4, !tbaa.struct !57
  %90 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 2
  %91 = load float, float* %90, align 4, !tbaa.struct !58
  %92 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 3
  %93 = load float, float* %92, align 4, !tbaa.struct !59
  %94 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 4
  %95 = load float, float* %94, align 4, !tbaa.struct !60
  %96 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 5
  %97 = load float, float* %96, align 4, !tbaa.struct !61
  %98 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 6
  %99 = load float, float* %98, align 4, !tbaa.struct !62
  %100 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 7
  %101 = load float, float* %100, align 4, !tbaa.struct !63
  %102 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 0
  %103 = load float, float* %102, align 4, !tbaa.struct !64
  %104 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 1
  %105 = load float, float* %104, align 4, !tbaa.struct !65
  %106 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 2
  %107 = load float, float* %106, align 4, !tbaa.struct !66
  %108 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 3
  %109 = load float, float* %108, align 4, !tbaa.struct !67
  %110 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 4
  %111 = load float, float* %110, align 4, !tbaa.struct !68
  %112 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 5
  %113 = load float, float* %112, align 4, !tbaa.struct !69
  %114 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 6
  %115 = load float, float* %114, align 4, !tbaa.struct !70
  %116 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 7
  %117 = load float, float* %116, align 4, !tbaa.struct !71
  %118 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 0
  %119 = load float, float* %118, align 4, !tbaa.struct !72
  %120 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 1
  %121 = load float, float* %120, align 4, !tbaa.struct !73
  %122 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 2
  %123 = load float, float* %122, align 4, !tbaa.struct !74
  %124 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 3
  %125 = load float, float* %124, align 4, !tbaa.struct !75
  %126 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 4
  %127 = load float, float* %126, align 4, !tbaa.struct !76
  %128 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 5
  %129 = load float, float* %128, align 4, !tbaa.struct !77
  %130 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 6
  %131 = load float, float* %130, align 4, !tbaa.struct !78
  %132 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 7
  %133 = load float, float* %132, align 4, !tbaa.struct !79
  %134 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 0
  %135 = load float, float* %134, align 4, !tbaa.struct !80
  %136 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 1
  %137 = load float, float* %136, align 4, !tbaa.struct !81
  %138 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 2
  %139 = load float, float* %138, align 4, !tbaa.struct !82
  %140 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 3
  %141 = load float, float* %140, align 4, !tbaa.struct !83
  %142 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 4
  %143 = load float, float* %142, align 4, !tbaa.struct !84
  %144 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 5
  %145 = load float, float* %144, align 4, !tbaa.struct !85
  %146 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 6
  %147 = load float, float* %146, align 4, !tbaa.struct !86
  %148 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 7
  %149 = load float, float* %148, align 4, !tbaa.struct !87
  %150 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 0
  %151 = load float, float* %150, align 4, !tbaa.struct !88
  %152 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 1
  %153 = load float, float* %152, align 4, !tbaa.struct !89
  %154 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 2
  %155 = load float, float* %154, align 4, !tbaa.struct !90
  %156 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 3
  %157 = load float, float* %156, align 4, !tbaa.struct !91
  %158 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 4
  %159 = load float, float* %158, align 4, !tbaa.struct !92
  %160 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 5
  %161 = load float, float* %160, align 4, !tbaa.struct !93
  %162 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 6
  %163 = load float, float* %162, align 4, !tbaa.struct !94
  %164 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 7
  %165 = load float, float* %164, align 4, !tbaa.struct !95
  %166 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 0
  %167 = load float, float* %166, align 4, !tbaa.struct !96
  %168 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 1
  %169 = load float, float* %168, align 4, !tbaa.struct !97
  %170 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 2
  %171 = load float, float* %170, align 4, !tbaa.struct !98
  %172 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 3
  %173 = load float, float* %172, align 4, !tbaa.struct !99
  %174 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 4
  %175 = load float, float* %174, align 4, !tbaa.struct !100
  %176 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 5
  %177 = load float, float* %176, align 4, !tbaa.struct !101
  %178 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 6
  %179 = load float, float* %178, align 4, !tbaa.struct !102
  %180 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 7
  %181 = load float, float* %180, align 4, !tbaa.struct !103
  %182 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 0
  %183 = load float, float* %182, align 4, !tbaa.struct !104
  %184 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 1
  %185 = load float, float* %184, align 4, !tbaa.struct !105
  %186 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 2
  %187 = load float, float* %186, align 4, !tbaa.struct !106
  %188 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 3
  %189 = load float, float* %188, align 4, !tbaa.struct !107
  %190 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 4
  %191 = load float, float* %190, align 4, !tbaa.struct !108
  %192 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 5
  %193 = load float, float* %192, align 4, !tbaa.struct !109
  %194 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 6
  %195 = load float, float* %194, align 4, !tbaa.struct !110
  %196 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 7
  %197 = load float, float* %196, align 4, !tbaa.struct !111
  %198 = insertvalue [8 x %struct.tint_array.0] poison, float %71, 0, 0, 0
  %199 = insertvalue [8 x %struct.tint_array.0] %198, float %73, 0, 0, 1
  %200 = insertvalue [8 x %struct.tint_array.0] %199, float %75, 0, 0, 2
  %201 = insertvalue [8 x %struct.tint_array.0] %200, float %77, 0, 0, 3
  %202 = insertvalue [8 x %struct.tint_array.0] %201, float %79, 0, 0, 4
  %203 = insertvalue [8 x %struct.tint_array.0] %202, float %81, 0, 0, 5
  %204 = insertvalue [8 x %struct.tint_array.0] %203, float %83, 0, 0, 6
  %205 = insertvalue [8 x %struct.tint_array.0] %204, float %85, 0, 0, 7
  %206 = insertvalue [8 x %struct.tint_array.0] %205, float %87, 1, 0, 0
  %207 = insertvalue [8 x %struct.tint_array.0] %206, float %89, 1, 0, 1
  %208 = insertvalue [8 x %struct.tint_array.0] %207, float %91, 1, 0, 2
  %209 = insertvalue [8 x %struct.tint_array.0] %208, float %93, 1, 0, 3
  %210 = insertvalue [8 x %struct.tint_array.0] %209, float %95, 1, 0, 4
  %211 = insertvalue [8 x %struct.tint_array.0] %210, float %97, 1, 0, 5
  %212 = insertvalue [8 x %struct.tint_array.0] %211, float %99, 1, 0, 6
  %213 = insertvalue [8 x %struct.tint_array.0] %212, float %101, 1, 0, 7
  %214 = insertvalue [8 x %struct.tint_array.0] %213, float %103, 2, 0, 0
  %215 = insertvalue [8 x %struct.tint_array.0] %214, float %105, 2, 0, 1
  %216 = insertvalue [8 x %struct.tint_array.0] %215, float %107, 2, 0, 2
  %217 = insertvalue [8 x %struct.tint_array.0] %216, float %109, 2, 0, 3
  %218 = insertvalue [8 x %struct.tint_array.0] %217, float %111, 2, 0, 4
  %219 = insertvalue [8 x %struct.tint_array.0] %218, float %113, 2, 0, 5
  %220 = insertvalue [8 x %struct.tint_array.0] %219, float %115, 2, 0, 6
  %221 = insertvalue [8 x %struct.tint_array.0] %220, float %117, 2, 0, 7
  %222 = insertvalue [8 x %struct.tint_array.0] %221, float %119, 3, 0, 0
  %223 = insertvalue [8 x %struct.tint_array.0] %222, float %121, 3, 0, 1
  %224 = insertvalue [8 x %struct.tint_array.0] %223, float %123, 3, 0, 2
  %225 = insertvalue [8 x %struct.tint_array.0] %224, float %125, 3, 0, 3
  %226 = insertvalue [8 x %struct.tint_array.0] %225, float %127, 3, 0, 4
  %227 = insertvalue [8 x %struct.tint_array.0] %226, float %129, 3, 0, 5
  %228 = insertvalue [8 x %struct.tint_array.0] %227, float %131, 3, 0, 6
  %229 = insertvalue [8 x %struct.tint_array.0] %228, float %133, 3, 0, 7
  %230 = insertvalue [8 x %struct.tint_array.0] %229, float %135, 4, 0, 0
  %231 = insertvalue [8 x %struct.tint_array.0] %230, float %137, 4, 0, 1
  %232 = insertvalue [8 x %struct.tint_array.0] %231, float %139, 4, 0, 2
  %233 = insertvalue [8 x %struct.tint_array.0] %232, float %141, 4, 0, 3
  %234 = insertvalue [8 x %struct.tint_array.0] %233, float %143, 4, 0, 4
  %235 = insertvalue [8 x %struct.tint_array.0] %234, float %145, 4, 0, 5
  %236 = insertvalue [8 x %struct.tint_array.0] %235, float %147, 4, 0, 6
  %237 = insertvalue [8 x %struct.tint_array.0] %236, float %149, 4, 0, 7
  %238 = insertvalue [8 x %struct.tint_array.0] %237, float %151, 5, 0, 0
  %239 = insertvalue [8 x %struct.tint_array.0] %238, float %153, 5, 0, 1
  %240 = insertvalue [8 x %struct.tint_array.0] %239, float %155, 5, 0, 2
  %241 = insertvalue [8 x %struct.tint_array.0] %240, float %157, 5, 0, 3
  %242 = insertvalue [8 x %struct.tint_array.0] %241, float %159, 5, 0, 4
  %243 = insertvalue [8 x %struct.tint_array.0] %242, float %161, 5, 0, 5
  %244 = insertvalue [8 x %struct.tint_array.0] %243, float %163, 5, 0, 6
  %245 = insertvalue [8 x %struct.tint_array.0] %244, float %165, 5, 0, 7
  %246 = insertvalue [8 x %struct.tint_array.0] %245, float %167, 6, 0, 0
  %247 = insertvalue [8 x %struct.tint_array.0] %246, float %169, 6, 0, 1
  %248 = insertvalue [8 x %struct.tint_array.0] %247, float %171, 6, 0, 2
  %249 = insertvalue [8 x %struct.tint_array.0] %248, float %173, 6, 0, 3
  %250 = insertvalue [8 x %struct.tint_array.0] %249, float %175, 6, 0, 4
  %251 = insertvalue [8 x %struct.tint_array.0] %250, float %177, 6, 0, 5
  %252 = insertvalue [8 x %struct.tint_array.0] %251, float %179, 6, 0, 6
  %253 = insertvalue [8 x %struct.tint_array.0] %252, float %181, 6, 0, 7
  %254 = insertvalue [8 x %struct.tint_array.0] %253, float %183, 7, 0, 0
  %255 = insertvalue [8 x %struct.tint_array.0] %254, float %185, 7, 0, 1
  %256 = insertvalue [8 x %struct.tint_array.0] %255, float %187, 7, 0, 2
  %257 = insertvalue [8 x %struct.tint_array.0] %256, float %189, 7, 0, 3
  %258 = insertvalue [8 x %struct.tint_array.0] %257, float %191, 7, 0, 4
  %259 = insertvalue [8 x %struct.tint_array.0] %258, float %193, 7, 0, 5
  %260 = insertvalue [8 x %struct.tint_array.0] %259, float %195, 7, 0, 6
  %261 = insertvalue [8 x %struct.tint_array.0] %260, float %197, 7, 0, 7
  %262 = add nsw i32 %12, -1
  br label %272

263:                                              ; preds = %66, %263
  %264 = phi i32 [ 0, %66 ], [ %267, %263 ]
  %265 = zext i32 %264 to i64
  %266 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 %265, i32 0, i64 %68
  store float 1.000000e+00, float* %266, align 4, !tbaa !28
  %267 = add nuw nsw i32 %264, 1
  %268 = icmp eq i32 %267, 8
  br i1 %268, label %269, label %263, !llvm.loop !112

269:                                              ; preds = %263
  %270 = add nuw nsw i32 %67, 1
  %271 = icmp eq i32 %270, 8
  br i1 %271, label %69, label %66, !llvm.loop !113

272:                                              ; preds = %69, %283
  %273 = phi i32 [ 0, %69 ], [ %284, %283 ]
  br label %274

274:                                              ; preds = %272, %274
  %275 = phi i32 [ 0, %272 ], [ %281, %274 ]
  %276 = add nuw nsw i32 %275, %273
  %277 = tail call fast float @_Z9store_val10tint_arrayIS_IfLm8EELm8EEjj([8 x %struct.tint_array.0] %261, i32 noundef %273, i32 noundef %275) #8
  %278 = tail call i32 @air.min.u.i32(i32 %276, i32 %262) #6
  %279 = zext i32 %278 to i64
  %280 = getelementptr inbounds %struct.tint_array.2, %struct.tint_array.2 addrspace(1)* %1, i64 0, i32 0, i64 %279
  store float %277, float addrspace(1)* %280, align 4, !tbaa !28, !alias.scope !114, !noalias !115
  %281 = add nuw nsw i32 %275, 1
  %282 = icmp eq i32 %281, 4
  br i1 %282, label %283, label %274

283:                                              ; preds = %274
  %284 = add nuw nsw i32 %273, 1
  %285 = icmp eq i32 %284, 2
  br i1 %285, label %286, label %272, !llvm.loop !116

286:                                              ; preds = %283
  call void @llvm.lifetime.end.p0i8(i64 256, i8* nonnull %65) #7
  ret void
}

; Function Attrs: argmemonly mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #3

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: argmemonly mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #3

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i32 @air.min.u.i32(i32, i32) local_unnamed_addr #5

; Function Attrs: mustprogress nofree nosync nounwind readnone willreturn
declare i1 @air.all.v2i1(<2 x i1>) local_unnamed_addr #5

attributes #0 = { mustprogress nofree noinline nosync nounwind readnone willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind readnone willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { argmemonly convergent mustprogress nofree nosync nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "max-work-group-size"="1" "min-legal-vector-width"="2" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { argmemonly mustprogress nocallback nofree nosync nounwind willreturn }
attributes #4 = { argmemonly mustprogress nofree nounwind willreturn writeonly }
attributes #5 = { mustprogress nofree nosync nounwind readnone willreturn }
attributes #6 = { nounwind readnone willreturn }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!air.kernel = !{!9}
!air.compile_options = !{!21, !22, !23}
!llvm.ident = !{!24}
!air.version = !{!25}
!air.language_version = !{!26}
!air.source_file_name = !{!27}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 4]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{void (%struct.tint_array.1 addrspace(1)*, %struct.tint_array.2 addrspace(1)*, %struct.tint_array.1 addrspace(1)*, %struct.tint_immediate_data_struct addrspace(2)*)* @dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374, !10, !11, !20}
!10 = !{}
!11 = !{!12, !14, !16, !17}
!12 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !13, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"src0"}
!13 = !{i32 0, i32 4, i32 1, !"uint", !"elements"}
!14 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !15, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"dst"}
!15 = !{i32 0, i32 4, i32 1, !"float", !"elements"}
!16 = !{i32 2, !"air.buffer", !"air.location_index", i32 2, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !13, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"debug_out"}
!17 = !{i32 3, !"air.buffer", !"air.location_index", i32 30, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !18, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"tint_immediate_data_struct", !"air.arg_name", !"tint_immediate_data"}
!18 = !{!"air.struct_type_info", !19, i32 0, i32 16, i32 0, !"tint_array", !"tint_storage_buffer_sizes"}
!19 = !{i32 0, i32 16, i32 1, !"uint4", !"elements"}
!20 = !{!"air.max_work_group_size", i32 1}
!21 = !{!"air.compile.denorms_disable"}
!22 = !{!"air.compile.fast_math_enable"}
!23 = !{!"air.compile.framebuffer_fetch_enable"}
!24 = !{!"Apple metal version 32023.864 (metalfe-32023.864)"}
!25 = !{i32 2, i32 8, i32 0}
!26 = !{!"Metal", i32 4, i32 0, i32 0}
!27 = !{!"/private/tmp/metal_test/msl_noinline_storeval.metal"}
!28 = !{!29, !29, i64 0}
!29 = !{!"float", !30, i64 0}
!30 = !{!"omnipotent char", !31, i64 0}
!31 = !{!"Simple C++ TBAA"}
!32 = !{!33}
!33 = distinct !{!33, !34, !"air-alias-scope-arg(3)"}
!34 = distinct !{!34, !"air-alias-scopes(dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374)"}
!35 = !{!36, !37, !38}
!36 = distinct !{!36, !34, !"air-alias-scope-arg(0)"}
!37 = distinct !{!37, !34, !"air-alias-scope-arg(1)"}
!38 = distinct !{!38, !34, !"air-alias-scope-arg(2)"}
!39 = !{!40, !40, i64 0}
!40 = !{!"int", !30, i64 0}
!41 = !{!38}
!42 = !{!36, !37, !33}
!43 = !{!36}
!44 = !{!37, !38, !33}
!45 = distinct !{!45, !46}
!46 = !{!"llvm.loop.mustprogress"}
!47 = !{i64 0, i64 256, !48}
!48 = !{!30, !30, i64 0}
!49 = !{i64 0, i64 252, !48}
!50 = !{i64 0, i64 248, !48}
!51 = !{i64 0, i64 244, !48}
!52 = !{i64 0, i64 240, !48}
!53 = !{i64 0, i64 236, !48}
!54 = !{i64 0, i64 232, !48}
!55 = !{i64 0, i64 228, !48}
!56 = !{i64 0, i64 224, !48}
!57 = !{i64 0, i64 220, !48}
!58 = !{i64 0, i64 216, !48}
!59 = !{i64 0, i64 212, !48}
!60 = !{i64 0, i64 208, !48}
!61 = !{i64 0, i64 204, !48}
!62 = !{i64 0, i64 200, !48}
!63 = !{i64 0, i64 196, !48}
!64 = !{i64 0, i64 192, !48}
!65 = !{i64 0, i64 188, !48}
!66 = !{i64 0, i64 184, !48}
!67 = !{i64 0, i64 180, !48}
!68 = !{i64 0, i64 176, !48}
!69 = !{i64 0, i64 172, !48}
!70 = !{i64 0, i64 168, !48}
!71 = !{i64 0, i64 164, !48}
!72 = !{i64 0, i64 160, !48}
!73 = !{i64 0, i64 156, !48}
!74 = !{i64 0, i64 152, !48}
!75 = !{i64 0, i64 148, !48}
!76 = !{i64 0, i64 144, !48}
!77 = !{i64 0, i64 140, !48}
!78 = !{i64 0, i64 136, !48}
!79 = !{i64 0, i64 132, !48}
!80 = !{i64 0, i64 128, !48}
!81 = !{i64 0, i64 124, !48}
!82 = !{i64 0, i64 120, !48}
!83 = !{i64 0, i64 116, !48}
!84 = !{i64 0, i64 112, !48}
!85 = !{i64 0, i64 108, !48}
!86 = !{i64 0, i64 104, !48}
!87 = !{i64 0, i64 100, !48}
!88 = !{i64 0, i64 96, !48}
!89 = !{i64 0, i64 92, !48}
!90 = !{i64 0, i64 88, !48}
!91 = !{i64 0, i64 84, !48}
!92 = !{i64 0, i64 80, !48}
!93 = !{i64 0, i64 76, !48}
!94 = !{i64 0, i64 72, !48}
!95 = !{i64 0, i64 68, !48}
!96 = !{i64 0, i64 64, !48}
!97 = !{i64 0, i64 60, !48}
!98 = !{i64 0, i64 56, !48}
!99 = !{i64 0, i64 52, !48}
!100 = !{i64 0, i64 48, !48}
!101 = !{i64 0, i64 44, !48}
!102 = !{i64 0, i64 40, !48}
!103 = !{i64 0, i64 36, !48}
!104 = !{i64 0, i64 32, !48}
!105 = !{i64 0, i64 28, !48}
!106 = !{i64 0, i64 24, !48}
!107 = !{i64 0, i64 20, !48}
!108 = !{i64 0, i64 16, !48}
!109 = !{i64 0, i64 12, !48}
!110 = !{i64 0, i64 8, !48}
!111 = !{i64 0, i64 4, !48}
!112 = distinct !{!112, !46}
!113 = distinct !{!113, !46}
!114 = !{!37}
!115 = !{!36, !38, !33}
!116 = distinct !{!116, !46}
