; ModuleID = '/tmp/msl_robustness_off.metal'
source_filename = "/tmp/msl_robustness_off.metal"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v28-apple-macosx26.0.0"

%struct.tint_array.0 = type { [8 x float] }
%struct.tint_array = type { [8 x %struct.tint_array.0] }
%struct.tint_array.2 = type { [1 x float] }
%struct.tint_array.1 = type { [1 x i32] }
%struct.tint_array.4 = type { [3 x i32] }

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone willreturn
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
  %133 = zext i32 %2 to i64
  %134 = zext i32 %1 to i64
  %135 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 %133, i32 0, i64 %134
  %136 = load float, float* %135, align 4, !tbaa !25
  ret float %136
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone willreturn
define i32 @_Z12tint_mod_u32jj(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i32 %1, 0
  %4 = select i1 %3, i32 1, i32 %1
  %5 = urem i32 %0, %4
  ret i32 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone willreturn
define i32 @_Z12tint_div_u32jj(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i32 %1, 0
  %4 = select i1 %3, i32 1, i32 %1
  %5 = udiv i32 %0, %4
  ret i32 %5
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind
define void @dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374(%struct.tint_array.1 addrspace(1)* nocapture noundef readonly "air-buffer-no-alias" %0, %struct.tint_array.2 addrspace(1)* nocapture noundef writeonly "air-buffer-no-alias" %1, %struct.tint_array.1 addrspace(1)* nocapture noundef writeonly "air-buffer-no-alias" %2) local_unnamed_addr #1 {
  %4 = alloca %struct.tint_array, align 4
  %5 = alloca %struct.tint_array.4, align 4
  %6 = alloca %struct.tint_array, align 4
  %7 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %2, i64 0, i32 0, i64 0
  store i32 -559038737, i32 addrspace(1)* %7, align 4, !tbaa !29, !alias.scope !31, !noalias !34
  %8 = bitcast %struct.tint_array.4* %5 to i8*
  br label %9

9:                                                ; preds = %3, %19
  %10 = phi i32 [ 0, %3 ], [ %31, %19 ]
  call void @llvm.lifetime.start.p0i8(i64 12, i8* nonnull %8) #4
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(12) %8, i8 0, i64 12, i1 false)
  br label %11

11:                                               ; preds = %9, %11
  %12 = phi i32 [ 0, %9 ], [ %17, %11 ]
  %13 = zext i32 %12 to i64
  %14 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %0, i64 0, i32 0, i64 %13
  %15 = load i32, i32 addrspace(1)* %14, align 4, !tbaa !29, !alias.scope !37, !noalias !38
  %16 = getelementptr inbounds %struct.tint_array.4, %struct.tint_array.4* %5, i64 0, i32 0, i64 %13
  store i32 %15, i32* %16, align 4, !tbaa !29
  %17 = add nuw nsw i32 %12, 1
  %18 = icmp eq i32 %17, 3
  br i1 %18, label %19, label %11, !llvm.loop !39

19:                                               ; preds = %11
  %20 = lshr exact i32 %10, 5
  %21 = lshr i32 %10, 7
  %22 = zext i32 %21 to i64
  %23 = getelementptr inbounds %struct.tint_array.4, %struct.tint_array.4* %5, i64 0, i32 0, i64 %22
  %24 = load i32, i32* %23, align 4, !tbaa !29
  %25 = lshr exact i32 %10, 2
  %26 = lshr i32 %24, %25
  %27 = and i32 %26, 255
  %28 = add nuw nsw i32 %20, 1
  %29 = zext i32 %28 to i64
  %30 = getelementptr inbounds %struct.tint_array.1, %struct.tint_array.1 addrspace(1)* %2, i64 0, i32 0, i64 %29
  store i32 %27, i32 addrspace(1)* %30, align 4, !tbaa !29, !alias.scope !31, !noalias !34
  %31 = add nuw nsw i32 %10, 32
  call void @llvm.lifetime.end.p0i8(i64 12, i8* nonnull %8) #4
  %32 = icmp ult i32 %10, 64
  br i1 %32, label %9, label %33

33:                                               ; preds = %19
  %34 = bitcast %struct.tint_array* %6 to i8*
  call void @llvm.lifetime.start.p0i8(i64 256, i8* nonnull %34) #4
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(256) %34, i8 0, i64 256, i1 false)
  br label %35

35:                                               ; preds = %33, %238
  %36 = phi i32 [ 0, %33 ], [ %239, %238 ]
  %37 = zext i32 %36 to i64
  br label %232

38:                                               ; preds = %238
  %39 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 0
  %40 = load float, float* %39, align 4, !tbaa.struct !41
  %41 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 1
  %42 = load float, float* %41, align 4, !tbaa.struct !43
  %43 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 2
  %44 = load float, float* %43, align 4, !tbaa.struct !44
  %45 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 3
  %46 = load float, float* %45, align 4, !tbaa.struct !45
  %47 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 4
  %48 = load float, float* %47, align 4, !tbaa.struct !46
  %49 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 5
  %50 = load float, float* %49, align 4, !tbaa.struct !47
  %51 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 6
  %52 = load float, float* %51, align 4, !tbaa.struct !48
  %53 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 0, i32 0, i64 7
  %54 = load float, float* %53, align 4, !tbaa.struct !49
  %55 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 0
  %56 = load float, float* %55, align 4, !tbaa.struct !50
  %57 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 1
  %58 = load float, float* %57, align 4, !tbaa.struct !51
  %59 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 2
  %60 = load float, float* %59, align 4, !tbaa.struct !52
  %61 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 3
  %62 = load float, float* %61, align 4, !tbaa.struct !53
  %63 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 4
  %64 = load float, float* %63, align 4, !tbaa.struct !54
  %65 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 5
  %66 = load float, float* %65, align 4, !tbaa.struct !55
  %67 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 6
  %68 = load float, float* %67, align 4, !tbaa.struct !56
  %69 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 1, i32 0, i64 7
  %70 = load float, float* %69, align 4, !tbaa.struct !57
  %71 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 0
  %72 = load float, float* %71, align 4, !tbaa.struct !58
  %73 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 1
  %74 = load float, float* %73, align 4, !tbaa.struct !59
  %75 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 2
  %76 = load float, float* %75, align 4, !tbaa.struct !60
  %77 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 3
  %78 = load float, float* %77, align 4, !tbaa.struct !61
  %79 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 4
  %80 = load float, float* %79, align 4, !tbaa.struct !62
  %81 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 5
  %82 = load float, float* %81, align 4, !tbaa.struct !63
  %83 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 6
  %84 = load float, float* %83, align 4, !tbaa.struct !64
  %85 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 2, i32 0, i64 7
  %86 = load float, float* %85, align 4, !tbaa.struct !65
  %87 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 0
  %88 = load float, float* %87, align 4, !tbaa.struct !66
  %89 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 1
  %90 = load float, float* %89, align 4, !tbaa.struct !67
  %91 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 2
  %92 = load float, float* %91, align 4, !tbaa.struct !68
  %93 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 3
  %94 = load float, float* %93, align 4, !tbaa.struct !69
  %95 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 4
  %96 = load float, float* %95, align 4, !tbaa.struct !70
  %97 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 5
  %98 = load float, float* %97, align 4, !tbaa.struct !71
  %99 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 6
  %100 = load float, float* %99, align 4, !tbaa.struct !72
  %101 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 3, i32 0, i64 7
  %102 = load float, float* %101, align 4, !tbaa.struct !73
  %103 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 0
  %104 = load float, float* %103, align 4, !tbaa.struct !74
  %105 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 1
  %106 = load float, float* %105, align 4, !tbaa.struct !75
  %107 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 2
  %108 = load float, float* %107, align 4, !tbaa.struct !76
  %109 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 3
  %110 = load float, float* %109, align 4, !tbaa.struct !77
  %111 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 4
  %112 = load float, float* %111, align 4, !tbaa.struct !78
  %113 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 5
  %114 = load float, float* %113, align 4, !tbaa.struct !79
  %115 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 6
  %116 = load float, float* %115, align 4, !tbaa.struct !80
  %117 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 4, i32 0, i64 7
  %118 = load float, float* %117, align 4, !tbaa.struct !81
  %119 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 0
  %120 = load float, float* %119, align 4, !tbaa.struct !82
  %121 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 1
  %122 = load float, float* %121, align 4, !tbaa.struct !83
  %123 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 2
  %124 = load float, float* %123, align 4, !tbaa.struct !84
  %125 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 3
  %126 = load float, float* %125, align 4, !tbaa.struct !85
  %127 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 4
  %128 = load float, float* %127, align 4, !tbaa.struct !86
  %129 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 5
  %130 = load float, float* %129, align 4, !tbaa.struct !87
  %131 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 6
  %132 = load float, float* %131, align 4, !tbaa.struct !88
  %133 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 5, i32 0, i64 7
  %134 = load float, float* %133, align 4, !tbaa.struct !89
  %135 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 0
  %136 = load float, float* %135, align 4, !tbaa.struct !90
  %137 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 1
  %138 = load float, float* %137, align 4, !tbaa.struct !91
  %139 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 2
  %140 = load float, float* %139, align 4, !tbaa.struct !92
  %141 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 3
  %142 = load float, float* %141, align 4, !tbaa.struct !93
  %143 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 4
  %144 = load float, float* %143, align 4, !tbaa.struct !94
  %145 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 5
  %146 = load float, float* %145, align 4, !tbaa.struct !95
  %147 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 6
  %148 = load float, float* %147, align 4, !tbaa.struct !96
  %149 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 6, i32 0, i64 7
  %150 = load float, float* %149, align 4, !tbaa.struct !97
  %151 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 0
  %152 = load float, float* %151, align 4, !tbaa.struct !98
  %153 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 1
  %154 = load float, float* %153, align 4, !tbaa.struct !99
  %155 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 2
  %156 = load float, float* %155, align 4, !tbaa.struct !100
  %157 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 3
  %158 = load float, float* %157, align 4, !tbaa.struct !101
  %159 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 4
  %160 = load float, float* %159, align 4, !tbaa.struct !102
  %161 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 5
  %162 = load float, float* %161, align 4, !tbaa.struct !103
  %163 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 6
  %164 = load float, float* %163, align 4, !tbaa.struct !104
  %165 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 7, i32 0, i64 7
  %166 = load float, float* %165, align 4, !tbaa.struct !105
  %167 = bitcast %struct.tint_array* %4 to i8*
  %168 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 0
  %169 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 1
  %170 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 2
  %171 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 3
  %172 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 4
  %173 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 5
  %174 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 6
  %175 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 0, i32 0, i64 7
  %176 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 0
  %177 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 1
  %178 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 2
  %179 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 3
  %180 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 4
  %181 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 5
  %182 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 6
  %183 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 1, i32 0, i64 7
  %184 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 0
  %185 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 1
  %186 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 2
  %187 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 3
  %188 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 4
  %189 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 5
  %190 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 6
  %191 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 2, i32 0, i64 7
  %192 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 0
  %193 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 1
  %194 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 2
  %195 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 3
  %196 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 4
  %197 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 5
  %198 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 6
  %199 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 3, i32 0, i64 7
  %200 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 0
  %201 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 1
  %202 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 2
  %203 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 3
  %204 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 4
  %205 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 5
  %206 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 6
  %207 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 4, i32 0, i64 7
  %208 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 0
  %209 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 1
  %210 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 2
  %211 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 3
  %212 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 4
  %213 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 5
  %214 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 6
  %215 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 5, i32 0, i64 7
  %216 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 0
  %217 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 1
  %218 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 2
  %219 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 3
  %220 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 4
  %221 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 5
  %222 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 6
  %223 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 6, i32 0, i64 7
  %224 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 0
  %225 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 1
  %226 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 2
  %227 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 3
  %228 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 4
  %229 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 5
  %230 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 6
  %231 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 7, i32 0, i64 7
  br label %241

232:                                              ; preds = %35, %232
  %233 = phi i32 [ 0, %35 ], [ %236, %232 ]
  %234 = zext i32 %233 to i64
  %235 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %6, i64 0, i32 0, i64 %234, i32 0, i64 %37
  store float 1.000000e+00, float* %235, align 4, !tbaa !25
  %236 = add nuw nsw i32 %233, 1
  %237 = icmp eq i32 %236, 8
  br i1 %237, label %238, label %232, !llvm.loop !106

238:                                              ; preds = %232
  %239 = add nuw nsw i32 %36, 1
  %240 = icmp eq i32 %239, 8
  br i1 %240, label %38, label %35, !llvm.loop !107

241:                                              ; preds = %38, %254
  %242 = phi i32 [ 0, %38 ], [ %255, %254 ]
  %243 = zext i32 %242 to i64
  br label %244

244:                                              ; preds = %241, %244
  %245 = phi i32 [ 0, %241 ], [ %252, %244 ]
  %246 = add nuw nsw i32 %245, %242
  call void @llvm.lifetime.start.p0i8(i64 256, i8* nonnull %167)
  store float %40, float* %168, align 4
  store float %42, float* %169, align 4
  store float %44, float* %170, align 4
  store float %46, float* %171, align 4
  store float %48, float* %172, align 4
  store float %50, float* %173, align 4
  store float %52, float* %174, align 4
  store float %54, float* %175, align 4
  store float %56, float* %176, align 4
  store float %58, float* %177, align 4
  store float %60, float* %178, align 4
  store float %62, float* %179, align 4
  store float %64, float* %180, align 4
  store float %66, float* %181, align 4
  store float %68, float* %182, align 4
  store float %70, float* %183, align 4
  store float %72, float* %184, align 4
  store float %74, float* %185, align 4
  store float %76, float* %186, align 4
  store float %78, float* %187, align 4
  store float %80, float* %188, align 4
  store float %82, float* %189, align 4
  store float %84, float* %190, align 4
  store float %86, float* %191, align 4
  store float %88, float* %192, align 4
  store float %90, float* %193, align 4
  store float %92, float* %194, align 4
  store float %94, float* %195, align 4
  store float %96, float* %196, align 4
  store float %98, float* %197, align 4
  store float %100, float* %198, align 4
  store float %102, float* %199, align 4
  store float %104, float* %200, align 4
  store float %106, float* %201, align 4
  store float %108, float* %202, align 4
  store float %110, float* %203, align 4
  store float %112, float* %204, align 4
  store float %114, float* %205, align 4
  store float %116, float* %206, align 4
  store float %118, float* %207, align 4
  store float %120, float* %208, align 4
  store float %122, float* %209, align 4
  store float %124, float* %210, align 4
  store float %126, float* %211, align 4
  store float %128, float* %212, align 4
  store float %130, float* %213, align 4
  store float %132, float* %214, align 4
  store float %134, float* %215, align 4
  store float %136, float* %216, align 4
  store float %138, float* %217, align 4
  store float %140, float* %218, align 4
  store float %142, float* %219, align 4
  store float %144, float* %220, align 4
  store float %146, float* %221, align 4
  store float %148, float* %222, align 4
  store float %150, float* %223, align 4
  store float %152, float* %224, align 4
  store float %154, float* %225, align 4
  store float %156, float* %226, align 4
  store float %158, float* %227, align 4
  store float %160, float* %228, align 4
  store float %162, float* %229, align 4
  store float %164, float* %230, align 4
  store float %166, float* %231, align 4
  %247 = zext i32 %245 to i64
  %248 = getelementptr inbounds %struct.tint_array, %struct.tint_array* %4, i64 0, i32 0, i64 %247, i32 0, i64 %243
  %249 = load float, float* %248, align 4, !tbaa !25
  call void @llvm.lifetime.end.p0i8(i64 256, i8* nonnull %167)
  %250 = zext i32 %246 to i64
  %251 = getelementptr inbounds %struct.tint_array.2, %struct.tint_array.2 addrspace(1)* %1, i64 0, i32 0, i64 %250
  store float %249, float addrspace(1)* %251, align 4, !tbaa !25, !alias.scope !108, !noalias !109
  %252 = add nuw nsw i32 %245, 1
  %253 = icmp eq i32 %252, 4
  br i1 %253, label %254, label %244

254:                                              ; preds = %244
  %255 = add nuw nsw i32 %242, 1
  %256 = icmp eq i32 %255, 2
  br i1 %256, label %257, label %241, !llvm.loop !110

257:                                              ; preds = %254
  call void @llvm.lifetime.end.p0i8(i64 256, i8* nonnull %34) #4
  ret void
}

; Function Attrs: argmemonly mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #3

; Function Attrs: argmemonly mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind readnone willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { argmemonly mustprogress nofree nosync nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "max-work-group-size"="1" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { argmemonly mustprogress nocallback nofree nosync nounwind willreturn }
attributes #3 = { argmemonly mustprogress nofree nounwind willreturn writeonly }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!air.kernel = !{!9}
!air.compile_options = !{!18, !19, !20}
!llvm.ident = !{!21}
!air.version = !{!22}
!air.language_version = !{!23}
!air.source_file_name = !{!24}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 4]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{void (%struct.tint_array.1 addrspace(1)*, %struct.tint_array.2 addrspace(1)*, %struct.tint_array.1 addrspace(1)*)* @dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374, !10, !11, !17}
!10 = !{}
!11 = !{!12, !14, !16}
!12 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !13, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"src0"}
!13 = !{i32 0, i32 4, i32 1, !"uint", !"elements"}
!14 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !15, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"dst"}
!15 = !{i32 0, i32 4, i32 1, !"float", !"elements"}
!16 = !{i32 2, !"air.buffer", !"air.location_index", i32 2, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.struct_type_info", !13, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"tint_array", !"air.arg_name", !"debug_out"}
!17 = !{!"air.max_work_group_size", i32 1}
!18 = !{!"air.compile.denorms_disable"}
!19 = !{!"air.compile.fast_math_enable"}
!20 = !{!"air.compile.framebuffer_fetch_enable"}
!21 = !{!"Apple metal version 32023.864 (metalfe-32023.864)"}
!22 = !{i32 2, i32 8, i32 0}
!23 = !{!"Metal", i32 4, i32 0, i32 0}
!24 = !{!"/private/tmp/msl_robustness_off.metal"}
!25 = !{!26, !26, i64 0}
!26 = !{!"float", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C++ TBAA"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !27, i64 0}
!31 = !{!32}
!32 = distinct !{!32, !33, !"air-alias-scope-arg(2)"}
!33 = distinct !{!33, !"air-alias-scopes(dawn_entry_point_687474703a2f2f6c6f63616c686f737420687474703a2f2f6c6f63616c686f7374)"}
!34 = !{!35, !36}
!35 = distinct !{!35, !33, !"air-alias-scope-arg(0)"}
!36 = distinct !{!36, !33, !"air-alias-scope-arg(1)"}
!37 = !{!35}
!38 = !{!36, !32}
!39 = distinct !{!39, !40}
!40 = !{!"llvm.loop.mustprogress"}
!41 = !{i64 0, i64 256, !42}
!42 = !{!27, !27, i64 0}
!43 = !{i64 0, i64 252, !42}
!44 = !{i64 0, i64 248, !42}
!45 = !{i64 0, i64 244, !42}
!46 = !{i64 0, i64 240, !42}
!47 = !{i64 0, i64 236, !42}
!48 = !{i64 0, i64 232, !42}
!49 = !{i64 0, i64 228, !42}
!50 = !{i64 0, i64 224, !42}
!51 = !{i64 0, i64 220, !42}
!52 = !{i64 0, i64 216, !42}
!53 = !{i64 0, i64 212, !42}
!54 = !{i64 0, i64 208, !42}
!55 = !{i64 0, i64 204, !42}
!56 = !{i64 0, i64 200, !42}
!57 = !{i64 0, i64 196, !42}
!58 = !{i64 0, i64 192, !42}
!59 = !{i64 0, i64 188, !42}
!60 = !{i64 0, i64 184, !42}
!61 = !{i64 0, i64 180, !42}
!62 = !{i64 0, i64 176, !42}
!63 = !{i64 0, i64 172, !42}
!64 = !{i64 0, i64 168, !42}
!65 = !{i64 0, i64 164, !42}
!66 = !{i64 0, i64 160, !42}
!67 = !{i64 0, i64 156, !42}
!68 = !{i64 0, i64 152, !42}
!69 = !{i64 0, i64 148, !42}
!70 = !{i64 0, i64 144, !42}
!71 = !{i64 0, i64 140, !42}
!72 = !{i64 0, i64 136, !42}
!73 = !{i64 0, i64 132, !42}
!74 = !{i64 0, i64 128, !42}
!75 = !{i64 0, i64 124, !42}
!76 = !{i64 0, i64 120, !42}
!77 = !{i64 0, i64 116, !42}
!78 = !{i64 0, i64 112, !42}
!79 = !{i64 0, i64 108, !42}
!80 = !{i64 0, i64 104, !42}
!81 = !{i64 0, i64 100, !42}
!82 = !{i64 0, i64 96, !42}
!83 = !{i64 0, i64 92, !42}
!84 = !{i64 0, i64 88, !42}
!85 = !{i64 0, i64 84, !42}
!86 = !{i64 0, i64 80, !42}
!87 = !{i64 0, i64 76, !42}
!88 = !{i64 0, i64 72, !42}
!89 = !{i64 0, i64 68, !42}
!90 = !{i64 0, i64 64, !42}
!91 = !{i64 0, i64 60, !42}
!92 = !{i64 0, i64 56, !42}
!93 = !{i64 0, i64 52, !42}
!94 = !{i64 0, i64 48, !42}
!95 = !{i64 0, i64 44, !42}
!96 = !{i64 0, i64 40, !42}
!97 = !{i64 0, i64 36, !42}
!98 = !{i64 0, i64 32, !42}
!99 = !{i64 0, i64 28, !42}
!100 = !{i64 0, i64 24, !42}
!101 = !{i64 0, i64 20, !42}
!102 = !{i64 0, i64 16, !42}
!103 = !{i64 0, i64 12, !42}
!104 = !{i64 0, i64 8, !42}
!105 = !{i64 0, i64 4, !42}
!106 = distinct !{!106, !40}
!107 = distinct !{!107, !40}
!108 = !{!36}
!109 = !{!35, !32}
!110 = distinct !{!110, !40}
