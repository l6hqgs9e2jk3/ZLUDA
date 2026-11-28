; Function Attrs: denormal_fpenv(dynamic)
declare hidden <4 x float> @__zluda_ptx_impl_mma_sync_aligned_m16n8k16_row_col_f32_bf16_bf16_f32(<4 x i32>, <2 x i32>, <4 x float>) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(ieee)
define amdgpu_kernel void @mma_m16n8k16_f32_bf16_bf16_f32_2x(ptr addrspace(4) byref(i64) %"131") #1 {
  %"132" = alloca i64, align 8, addrspace(5)
  %"133" = alloca i64, align 8, addrspace(5)
  %"134" = alloca i32, align 4, addrspace(5)
  %"135" = alloca float, align 4, addrspace(5)
  %"136" = alloca float, align 4, addrspace(5)
  %"137" = alloca float, align 4, addrspace(5)
  %"138" = alloca float, align 4, addrspace(5)
  %"139" = alloca float, align 4, addrspace(5)
  %"140" = alloca float, align 4, addrspace(5)
  %"141" = alloca float, align 4, addrspace(5)
  %"142" = alloca float, align 4, addrspace(5)
  %"143" = alloca i32, align 4, addrspace(5)
  %"144" = alloca i32, align 4, addrspace(5)
  %"145" = alloca i32, align 4, addrspace(5)
  %"146" = alloca i32, align 4, addrspace(5)
  %"147" = alloca i32, align 4, addrspace(5)
  %"148" = alloca i32, align 4, addrspace(5)
  %"149" = alloca i32, align 4, addrspace(5)
  %"150" = alloca i32, align 4, addrspace(5)
  %"151" = alloca float, align 4, addrspace(5)
  %"152" = alloca float, align 4, addrspace(5)
  %"153" = alloca float, align 4, addrspace(5)
  %"154" = alloca float, align 4, addrspace(5)
  %"155" = alloca float, align 4, addrspace(5)
  %"156" = alloca float, align 4, addrspace(5)
  %"157" = alloca float, align 4, addrspace(5)
  %"158" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"129"

"129":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"131", align 8
  store i64 %2, ptr addrspace(5) %"132", align 8
  %"97" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"97", ptr addrspace(5) %"134", align 4
  %3 = load i32, ptr addrspace(5) %"134", align 4
  %"161" = uitofp i32 %3 to float
  store float %"161", ptr addrspace(5) %"135", align 4
  %4 = load float, ptr addrspace(5) %"135", align 4
  %"163" = fmul float %4, 8.000000e+00
  store float %"163", ptr addrspace(5) %"135", align 4
  %5 = load float, ptr addrspace(5) %"135", align 4
  %"165" = fadd float %5, 1.000000e+00
  store float %"165", ptr addrspace(5) %"136", align 4
  %6 = load float, ptr addrspace(5) %"135", align 4
  %"167" = fadd float %6, 2.000000e+00
  store float %"167", ptr addrspace(5) %"137", align 4
  %7 = load float, ptr addrspace(5) %"135", align 4
  %"169" = fadd float %7, 3.000000e+00
  store float %"169", ptr addrspace(5) %"138", align 4
  %8 = load float, ptr addrspace(5) %"135", align 4
  %"171" = fadd float %8, 4.000000e+00
  store float %"171", ptr addrspace(5) %"139", align 4
  %9 = load float, ptr addrspace(5) %"135", align 4
  %"173" = fadd float %9, 5.000000e+00
  store float %"173", ptr addrspace(5) %"140", align 4
  %10 = load float, ptr addrspace(5) %"135", align 4
  %"175" = fadd float %10, 6.000000e+00
  store float %"175", ptr addrspace(5) %"141", align 4
  %11 = load float, ptr addrspace(5) %"135", align 4
  %"177" = fadd float %11, 7.000000e+00
  store float %"177", ptr addrspace(5) %"142", align 4
  %12 = load float, ptr addrspace(5) %"135", align 4
  %13 = load float, ptr addrspace(5) %"136", align 4
  %14 = fptrunc float %12 to bfloat
  %15 = fptrunc float %13 to bfloat
  %16 = insertelement <2 x bfloat> poison, bfloat %14, i32 1
  %"254" = insertelement <2 x bfloat> %16, bfloat %15, i32 0
  %"179" = bitcast <2 x bfloat> %"254" to i32
  store i32 %"179", ptr addrspace(5) %"143", align 4
  %17 = load float, ptr addrspace(5) %"137", align 4
  %18 = load float, ptr addrspace(5) %"138", align 4
  %19 = fptrunc float %17 to bfloat
  %20 = fptrunc float %18 to bfloat
  %21 = insertelement <2 x bfloat> poison, bfloat %19, i32 1
  %"255" = insertelement <2 x bfloat> %21, bfloat %20, i32 0
  %"182" = bitcast <2 x bfloat> %"255" to i32
  store i32 %"182", ptr addrspace(5) %"144", align 4
  %22 = load float, ptr addrspace(5) %"139", align 4
  %23 = load float, ptr addrspace(5) %"140", align 4
  %24 = fptrunc float %22 to bfloat
  %25 = fptrunc float %23 to bfloat
  %26 = insertelement <2 x bfloat> poison, bfloat %24, i32 1
  %"256" = insertelement <2 x bfloat> %26, bfloat %25, i32 0
  %"185" = bitcast <2 x bfloat> %"256" to i32
  store i32 %"185", ptr addrspace(5) %"145", align 4
  %27 = load float, ptr addrspace(5) %"141", align 4
  %28 = load float, ptr addrspace(5) %"142", align 4
  %29 = fptrunc float %27 to bfloat
  %30 = fptrunc float %28 to bfloat
  %31 = insertelement <2 x bfloat> poison, bfloat %29, i32 1
  %"257" = insertelement <2 x bfloat> %31, bfloat %30, i32 0
  %"188" = bitcast <2 x bfloat> %"257" to i32
  store i32 %"188", ptr addrspace(5) %"146", align 4
  %32 = load float, ptr addrspace(5) %"135", align 4
  %33 = load float, ptr addrspace(5) %"136", align 4
  %34 = fptrunc float %32 to bfloat
  %35 = fptrunc float %33 to bfloat
  %36 = insertelement <2 x bfloat> poison, bfloat %34, i32 1
  %"258" = insertelement <2 x bfloat> %36, bfloat %35, i32 0
  %"191" = bitcast <2 x bfloat> %"258" to i32
  store i32 %"191", ptr addrspace(5) %"147", align 4
  %37 = load float, ptr addrspace(5) %"137", align 4
  %38 = load float, ptr addrspace(5) %"138", align 4
  %39 = fptrunc float %37 to bfloat
  %40 = fptrunc float %38 to bfloat
  %41 = insertelement <2 x bfloat> poison, bfloat %39, i32 1
  %"259" = insertelement <2 x bfloat> %41, bfloat %40, i32 0
  %"194" = bitcast <2 x bfloat> %"259" to i32
  store i32 %"194", ptr addrspace(5) %"148", align 4
  %42 = load float, ptr addrspace(5) %"139", align 4
  %43 = load float, ptr addrspace(5) %"140", align 4
  %44 = fptrunc float %42 to bfloat
  %45 = fptrunc float %43 to bfloat
  %46 = insertelement <2 x bfloat> poison, bfloat %44, i32 1
  %"260" = insertelement <2 x bfloat> %46, bfloat %45, i32 0
  %"197" = bitcast <2 x bfloat> %"260" to i32
  store i32 %"197", ptr addrspace(5) %"149", align 4
  %47 = load float, ptr addrspace(5) %"141", align 4
  %48 = load float, ptr addrspace(5) %"142", align 4
  %49 = fptrunc float %47 to bfloat
  %50 = fptrunc float %48 to bfloat
  %51 = insertelement <2 x bfloat> poison, bfloat %49, i32 1
  %"261" = insertelement <2 x bfloat> %51, bfloat %50, i32 0
  %"200" = bitcast <2 x bfloat> %"261" to i32
  store i32 %"200", ptr addrspace(5) %"150", align 4
  %52 = load i32, ptr addrspace(5) %"143", align 4
  %53 = load i32, ptr addrspace(5) %"144", align 4
  %54 = load i32, ptr addrspace(5) %"145", align 4
  %55 = load i32, ptr addrspace(5) %"146", align 4
  %56 = insertelement <4 x i32> undef, i32 %52, i8 0
  %57 = insertelement <4 x i32> %56, i32 %53, i8 1
  %58 = insertelement <4 x i32> %57, i32 %54, i8 2
  %"107" = insertelement <4 x i32> %58, i32 %55, i8 3
  %59 = load i32, ptr addrspace(5) %"147", align 4
  %60 = load i32, ptr addrspace(5) %"148", align 4
  %61 = insertelement <2 x i32> undef, i32 %59, i8 0
  %"108" = insertelement <2 x i32> %61, i32 %60, i8 1
  %62 = load float, ptr addrspace(5) %"135", align 4
  %63 = load float, ptr addrspace(5) %"136", align 4
  %64 = load float, ptr addrspace(5) %"137", align 4
  %65 = load float, ptr addrspace(5) %"138", align 4
  %66 = insertelement <4 x float> undef, float %62, i8 0
  %67 = insertelement <4 x float> %66, float %63, i8 1
  %68 = insertelement <4 x float> %67, float %64, i8 2
  %"109" = insertelement <4 x float> %68, float %65, i8 3
  %"106" = call <4 x float> @__zluda_ptx_impl_mma_sync_aligned_m16n8k16_row_col_f32_bf16_bf16_f32(<4 x i32> %"107", <2 x i32> %"108", <4 x float> %"109")
  %"213" = extractelement <4 x float> %"106", i8 0
  %"214" = extractelement <4 x float> %"106", i8 1
  %"215" = extractelement <4 x float> %"106", i8 2
  %"216" = extractelement <4 x float> %"106", i8 3
  store float %"213", ptr addrspace(5) %"151", align 4
  store float %"214", ptr addrspace(5) %"152", align 4
  store float %"215", ptr addrspace(5) %"153", align 4
  store float %"216", ptr addrspace(5) %"154", align 4
  %69 = load i32, ptr addrspace(5) %"143", align 4
  %70 = load i32, ptr addrspace(5) %"144", align 4
  %71 = load i32, ptr addrspace(5) %"145", align 4
  %72 = load i32, ptr addrspace(5) %"146", align 4
  %73 = insertelement <4 x i32> undef, i32 %69, i8 0
  %74 = insertelement <4 x i32> %73, i32 %70, i8 1
  %75 = insertelement <4 x i32> %74, i32 %71, i8 2
  %"111" = insertelement <4 x i32> %75, i32 %72, i8 3
  %76 = load i32, ptr addrspace(5) %"149", align 4
  %77 = load i32, ptr addrspace(5) %"150", align 4
  %78 = insertelement <2 x i32> undef, i32 %76, i8 0
  %"112" = insertelement <2 x i32> %78, i32 %77, i8 1
  %79 = load float, ptr addrspace(5) %"139", align 4
  %80 = load float, ptr addrspace(5) %"140", align 4
  %81 = load float, ptr addrspace(5) %"141", align 4
  %82 = load float, ptr addrspace(5) %"142", align 4
  %83 = insertelement <4 x float> undef, float %79, i8 0
  %84 = insertelement <4 x float> %83, float %80, i8 1
  %85 = insertelement <4 x float> %84, float %81, i8 2
  %"113" = insertelement <4 x float> %85, float %82, i8 3
  %"110" = call <4 x float> @__zluda_ptx_impl_mma_sync_aligned_m16n8k16_row_col_f32_bf16_bf16_f32(<4 x i32> %"111", <2 x i32> %"112", <4 x float> %"113")
  %"227" = extractelement <4 x float> %"110", i8 0
  %"228" = extractelement <4 x float> %"110", i8 1
  %"229" = extractelement <4 x float> %"110", i8 2
  %"230" = extractelement <4 x float> %"110", i8 3
  store float %"227", ptr addrspace(5) %"155", align 4
  store float %"228", ptr addrspace(5) %"156", align 4
  store float %"229", ptr addrspace(5) %"157", align 4
  store float %"230", ptr addrspace(5) %"158", align 4
  %86 = load i32, ptr addrspace(5) %"134", align 4
  %"231" = zext i32 %86 to i64
  store i64 %"231", ptr addrspace(5) %"133", align 8
  %87 = load i64, ptr addrspace(5) %"133", align 8
  %"233" = mul i64 %87, 32
  store i64 %"233", ptr addrspace(5) %"133", align 8
  %88 = load i64, ptr addrspace(5) %"132", align 8
  %89 = load i64, ptr addrspace(5) %"133", align 8
  %"235" = add i64 %88, %89
  store i64 %"235", ptr addrspace(5) %"132", align 8
  %90 = load i64, ptr addrspace(5) %"132", align 8
  %91 = load float, ptr addrspace(5) %"151", align 4
  %"274" = inttoptr i64 %90 to ptr
  store float %91, ptr %"274", align 4
  %92 = load i64, ptr addrspace(5) %"132", align 8
  %"275" = inttoptr i64 %92 to ptr
  %"116" = getelementptr inbounds i8, ptr %"275", i64 4
  %93 = load float, ptr addrspace(5) %"152", align 4
  store float %93, ptr %"116", align 4
  %94 = load i64, ptr addrspace(5) %"132", align 8
  %"276" = inttoptr i64 %94 to ptr
  %"118" = getelementptr inbounds i8, ptr %"276", i64 8
  %95 = load float, ptr addrspace(5) %"153", align 4
  store float %95, ptr %"118", align 4
  %96 = load i64, ptr addrspace(5) %"132", align 8
  %"277" = inttoptr i64 %96 to ptr
  %"120" = getelementptr inbounds i8, ptr %"277", i64 12
  %97 = load float, ptr addrspace(5) %"154", align 4
  store float %97, ptr %"120", align 4
  %98 = load i64, ptr addrspace(5) %"132", align 8
  %"278" = inttoptr i64 %98 to ptr
  %"122" = getelementptr inbounds i8, ptr %"278", i64 16
  %99 = load float, ptr addrspace(5) %"155", align 4
  store float %99, ptr %"122", align 4
  %100 = load i64, ptr addrspace(5) %"132", align 8
  %"279" = inttoptr i64 %100 to ptr
  %"124" = getelementptr inbounds i8, ptr %"279", i64 20
  %101 = load float, ptr addrspace(5) %"156", align 4
  store float %101, ptr %"124", align 4
  %102 = load i64, ptr addrspace(5) %"132", align 8
  %"280" = inttoptr i64 %102 to ptr
  %"126" = getelementptr inbounds i8, ptr %"280", i64 24
  %103 = load float, ptr addrspace(5) %"157", align 4
  store float %103, ptr %"126", align 4
  %104 = load i64, ptr addrspace(5) %"132", align 8
  %"281" = inttoptr i64 %104 to ptr
  %"128" = getelementptr inbounds i8, ptr %"281", i64 28
  %105 = load float, ptr addrspace(5) %"158", align 4
  store float %105, ptr %"128", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
