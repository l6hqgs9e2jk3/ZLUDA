; Function Attrs: denormal_fpenv(dynamic)
declare hidden <4 x float> @__zluda_ptx_impl_mma_sync_aligned_m16n8k16_row_col_f32_bf16_bf16_f32(<4 x i32>, <2 x i32>, <4 x float>) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(ieee)
define amdgpu_kernel void @mma_m16n8k16_f32_bf16_bf16_f32(ptr addrspace(4) byref(i64) %"113") #1 {
  %"114" = alloca i64, align 8, addrspace(5)
  %"115" = alloca i64, align 8, addrspace(5)
  %"116" = alloca i32, align 4, addrspace(5)
  %"117" = alloca float, align 4, addrspace(5)
  %"118" = alloca float, align 4, addrspace(5)
  %"119" = alloca float, align 4, addrspace(5)
  %"120" = alloca float, align 4, addrspace(5)
  %"121" = alloca float, align 4, addrspace(5)
  %"122" = alloca float, align 4, addrspace(5)
  %"123" = alloca float, align 4, addrspace(5)
  %"124" = alloca float, align 4, addrspace(5)
  %"125" = alloca i32, align 4, addrspace(5)
  %"126" = alloca i32, align 4, addrspace(5)
  %"127" = alloca i32, align 4, addrspace(5)
  %"128" = alloca i32, align 4, addrspace(5)
  %"129" = alloca i32, align 4, addrspace(5)
  %"130" = alloca i32, align 4, addrspace(5)
  %"131" = alloca float, align 4, addrspace(5)
  %"132" = alloca float, align 4, addrspace(5)
  %"133" = alloca float, align 4, addrspace(5)
  %"134" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"111"

"111":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"113", align 8
  store i64 %2, ptr addrspace(5) %"114", align 8
  %"91" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"91", ptr addrspace(5) %"116", align 4
  %3 = load i32, ptr addrspace(5) %"116", align 4
  %"137" = uitofp i32 %3 to float
  store float %"137", ptr addrspace(5) %"117", align 4
  %4 = load float, ptr addrspace(5) %"117", align 4
  %"139" = fmul float %4, 8.000000e+00
  store float %"139", ptr addrspace(5) %"117", align 4
  %5 = load float, ptr addrspace(5) %"117", align 4
  %"141" = fadd float %5, 1.000000e+00
  store float %"141", ptr addrspace(5) %"118", align 4
  %6 = load float, ptr addrspace(5) %"117", align 4
  %"143" = fadd float %6, 2.000000e+00
  store float %"143", ptr addrspace(5) %"119", align 4
  %7 = load float, ptr addrspace(5) %"117", align 4
  %"145" = fadd float %7, 3.000000e+00
  store float %"145", ptr addrspace(5) %"120", align 4
  %8 = load float, ptr addrspace(5) %"117", align 4
  %"147" = fadd float %8, 4.000000e+00
  store float %"147", ptr addrspace(5) %"121", align 4
  %9 = load float, ptr addrspace(5) %"117", align 4
  %"149" = fadd float %9, 5.000000e+00
  store float %"149", ptr addrspace(5) %"122", align 4
  %10 = load float, ptr addrspace(5) %"117", align 4
  %"151" = fadd float %10, 6.000000e+00
  store float %"151", ptr addrspace(5) %"123", align 4
  %11 = load float, ptr addrspace(5) %"117", align 4
  %"153" = fadd float %11, 7.000000e+00
  store float %"153", ptr addrspace(5) %"124", align 4
  %12 = load float, ptr addrspace(5) %"117", align 4
  %13 = load float, ptr addrspace(5) %"118", align 4
  %14 = fptrunc float %12 to bfloat
  %15 = fptrunc float %13 to bfloat
  %16 = insertelement <2 x bfloat> poison, bfloat %14, i32 1
  %"202" = insertelement <2 x bfloat> %16, bfloat %15, i32 0
  %"155" = bitcast <2 x bfloat> %"202" to i32
  store i32 %"155", ptr addrspace(5) %"125", align 4
  %17 = load float, ptr addrspace(5) %"119", align 4
  %18 = load float, ptr addrspace(5) %"120", align 4
  %19 = fptrunc float %17 to bfloat
  %20 = fptrunc float %18 to bfloat
  %21 = insertelement <2 x bfloat> poison, bfloat %19, i32 1
  %"203" = insertelement <2 x bfloat> %21, bfloat %20, i32 0
  %"158" = bitcast <2 x bfloat> %"203" to i32
  store i32 %"158", ptr addrspace(5) %"126", align 4
  %22 = load float, ptr addrspace(5) %"121", align 4
  %23 = load float, ptr addrspace(5) %"122", align 4
  %24 = fptrunc float %22 to bfloat
  %25 = fptrunc float %23 to bfloat
  %26 = insertelement <2 x bfloat> poison, bfloat %24, i32 1
  %"204" = insertelement <2 x bfloat> %26, bfloat %25, i32 0
  %"161" = bitcast <2 x bfloat> %"204" to i32
  store i32 %"161", ptr addrspace(5) %"127", align 4
  %27 = load float, ptr addrspace(5) %"123", align 4
  %28 = load float, ptr addrspace(5) %"124", align 4
  %29 = fptrunc float %27 to bfloat
  %30 = fptrunc float %28 to bfloat
  %31 = insertelement <2 x bfloat> poison, bfloat %29, i32 1
  %"205" = insertelement <2 x bfloat> %31, bfloat %30, i32 0
  %"164" = bitcast <2 x bfloat> %"205" to i32
  store i32 %"164", ptr addrspace(5) %"128", align 4
  %32 = load float, ptr addrspace(5) %"117", align 4
  %33 = load float, ptr addrspace(5) %"118", align 4
  %34 = fptrunc float %32 to bfloat
  %35 = fptrunc float %33 to bfloat
  %36 = insertelement <2 x bfloat> poison, bfloat %34, i32 1
  %"206" = insertelement <2 x bfloat> %36, bfloat %35, i32 0
  %"167" = bitcast <2 x bfloat> %"206" to i32
  store i32 %"167", ptr addrspace(5) %"129", align 4
  %37 = load float, ptr addrspace(5) %"119", align 4
  %38 = load float, ptr addrspace(5) %"120", align 4
  %39 = fptrunc float %37 to bfloat
  %40 = fptrunc float %38 to bfloat
  %41 = insertelement <2 x bfloat> poison, bfloat %39, i32 1
  %"207" = insertelement <2 x bfloat> %41, bfloat %40, i32 0
  %"170" = bitcast <2 x bfloat> %"207" to i32
  store i32 %"170", ptr addrspace(5) %"130", align 4
  %42 = load i32, ptr addrspace(5) %"125", align 4
  %43 = load i32, ptr addrspace(5) %"126", align 4
  %44 = load i32, ptr addrspace(5) %"127", align 4
  %45 = load i32, ptr addrspace(5) %"128", align 4
  %46 = insertelement <4 x i32> undef, i32 %42, i8 0
  %47 = insertelement <4 x i32> %46, i32 %43, i8 1
  %48 = insertelement <4 x i32> %47, i32 %44, i8 2
  %"101" = insertelement <4 x i32> %48, i32 %45, i8 3
  %49 = load i32, ptr addrspace(5) %"129", align 4
  %50 = load i32, ptr addrspace(5) %"130", align 4
  %51 = insertelement <2 x i32> undef, i32 %49, i8 0
  %"102" = insertelement <2 x i32> %51, i32 %50, i8 1
  %52 = load float, ptr addrspace(5) %"117", align 4
  %53 = load float, ptr addrspace(5) %"118", align 4
  %54 = load float, ptr addrspace(5) %"119", align 4
  %55 = load float, ptr addrspace(5) %"120", align 4
  %56 = insertelement <4 x float> undef, float %52, i8 0
  %57 = insertelement <4 x float> %56, float %53, i8 1
  %58 = insertelement <4 x float> %57, float %54, i8 2
  %"103" = insertelement <4 x float> %58, float %55, i8 3
  %"100" = call <4 x float> @__zluda_ptx_impl_mma_sync_aligned_m16n8k16_row_col_f32_bf16_bf16_f32(<4 x i32> %"101", <2 x i32> %"102", <4 x float> %"103")
  %"183" = extractelement <4 x float> %"100", i8 0
  %"184" = extractelement <4 x float> %"100", i8 1
  %"185" = extractelement <4 x float> %"100", i8 2
  %"186" = extractelement <4 x float> %"100", i8 3
  store float %"183", ptr addrspace(5) %"131", align 4
  store float %"184", ptr addrspace(5) %"132", align 4
  store float %"185", ptr addrspace(5) %"133", align 4
  store float %"186", ptr addrspace(5) %"134", align 4
  %59 = load i32, ptr addrspace(5) %"116", align 4
  %"187" = zext i32 %59 to i64
  store i64 %"187", ptr addrspace(5) %"115", align 8
  %60 = load i64, ptr addrspace(5) %"115", align 8
  %"189" = mul i64 %60, 16
  store i64 %"189", ptr addrspace(5) %"115", align 8
  %61 = load i64, ptr addrspace(5) %"114", align 8
  %62 = load i64, ptr addrspace(5) %"115", align 8
  %"191" = add i64 %61, %62
  store i64 %"191", ptr addrspace(5) %"114", align 8
  %63 = load i64, ptr addrspace(5) %"114", align 8
  %64 = load float, ptr addrspace(5) %"131", align 4
  %"214" = inttoptr i64 %63 to ptr
  store float %64, ptr %"214", align 4
  %65 = load i64, ptr addrspace(5) %"114", align 8
  %"215" = inttoptr i64 %65 to ptr
  %"106" = getelementptr inbounds i8, ptr %"215", i64 4
  %66 = load float, ptr addrspace(5) %"132", align 4
  store float %66, ptr %"106", align 4
  %67 = load i64, ptr addrspace(5) %"114", align 8
  %"216" = inttoptr i64 %67 to ptr
  %"108" = getelementptr inbounds i8, ptr %"216", i64 8
  %68 = load float, ptr addrspace(5) %"133", align 4
  store float %68, ptr %"108", align 4
  %69 = load i64, ptr addrspace(5) %"114", align 8
  %"217" = inttoptr i64 %69 to ptr
  %"110" = getelementptr inbounds i8, ptr %"217", i64 12
  %70 = load float, ptr addrspace(5) %"134", align 4
  store float %70, ptr %"110", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
