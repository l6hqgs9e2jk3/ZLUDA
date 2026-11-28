; Function Attrs: denormal_fpenv(dynamic)
declare hidden <2 x i32> @__zluda_ptx_impl_shfl_sync_bfly_b32_pred(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shfl_sync_bfly_dynamic_delta_b32_pred(ptr addrspace(4) byref(i64) %"102") #1 {
  %"103" = alloca i64, align 8, addrspace(5)
  %"104" = alloca i64, align 8, addrspace(5)
  %"105" = alloca i32, align 4, addrspace(5)
  %"106" = alloca i32, align 4, addrspace(5)
  %"107" = alloca i32, align 4, addrspace(5)
  %"108" = alloca i32, align 4, addrspace(5)
  %"109" = alloca i32, align 4, addrspace(5)
  %"110" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"100"

"100":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"102", align 8
  store i64 %2, ptr addrspace(5) %"103", align 8
  store i32 32, ptr addrspace(5) %"106", align 4
  store i32 33, ptr addrspace(5) %"107", align 4
  store i32 63, ptr addrspace(5) %"108", align 4
  %"84" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"84", ptr addrspace(5) %"105", align 4
  %3 = load i32, ptr addrspace(5) %"105", align 4
  %"116" = zext i32 %3 to i64
  store i64 %"116", ptr addrspace(5) %"104", align 8
  %4 = load i64, ptr addrspace(5) %"104", align 8
  %"118" = mul i64 %4, 4
  store i64 %"118", ptr addrspace(5) %"104", align 8
  %5 = load i64, ptr addrspace(5) %"103", align 8
  %6 = load i64, ptr addrspace(5) %"104", align 8
  %"120" = add i64 %5, %6
  store i64 %"120", ptr addrspace(5) %"103", align 8
  %7 = load i32, ptr addrspace(5) %"105", align 4
  %8 = load i32, ptr addrspace(5) %"106", align 4
  %"166" = call <2 x i32> @__zluda_ptx_impl_shfl_sync_bfly_b32_pred(i32 %7, i32 %8, i32 31, i32 -1)
  %"154" = extractelement <2 x i32> %"166", i8 0
  %"167" = extractelement <2 x i32> %"166", i8 1
  %"124" = trunc i32 %"167" to i1
  store i32 %"154", ptr addrspace(5) %"109", align 4
  store i1 %"124", ptr addrspace(5) %"110", align 1
  %9 = load i1, ptr addrspace(5) %"110", align 1
  br i1 %9, label %"53", label %"52"

"52":                                             ; preds = %"100"
  %10 = load i32, ptr addrspace(5) %"109", align 4
  %"128" = add i32 %10, 1000
  store i32 %"128", ptr addrspace(5) %"109", align 4
  br label %"53"

"53":                                             ; preds = %"52", %"100"
  %11 = load i64, ptr addrspace(5) %"103", align 8
  %12 = load i32, ptr addrspace(5) %"109", align 4
  %"157" = inttoptr i64 %11 to ptr
  store i32 %12, ptr %"157", align 4
  %13 = load i64, ptr addrspace(5) %"103", align 8
  %"132" = add i64 %13, 256
  store i64 %"132", ptr addrspace(5) %"103", align 8
  %14 = load i32, ptr addrspace(5) %"105", align 4
  %15 = load i32, ptr addrspace(5) %"107", align 4
  %"174" = call <2 x i32> @__zluda_ptx_impl_shfl_sync_bfly_b32_pred(i32 %14, i32 %15, i32 31, i32 -1)
  %"158" = extractelement <2 x i32> %"174", i8 0
  %"175" = extractelement <2 x i32> %"174", i8 1
  %"135" = trunc i32 %"175" to i1
  store i32 %"158", ptr addrspace(5) %"109", align 4
  store i1 %"135", ptr addrspace(5) %"110", align 1
  %16 = load i1, ptr addrspace(5) %"110", align 1
  br i1 %16, label %"55", label %"54"

"54":                                             ; preds = %"53"
  %17 = load i32, ptr addrspace(5) %"109", align 4
  %"139" = add i32 %17, 1000
  store i32 %"139", ptr addrspace(5) %"109", align 4
  br label %"55"

"55":                                             ; preds = %"54", %"53"
  %18 = load i64, ptr addrspace(5) %"103", align 8
  %19 = load i32, ptr addrspace(5) %"109", align 4
  %"161" = inttoptr i64 %18 to ptr
  store i32 %19, ptr %"161", align 4
  %20 = load i64, ptr addrspace(5) %"103", align 8
  %"143" = add i64 %20, 256
  store i64 %"143", ptr addrspace(5) %"103", align 8
  %21 = load i32, ptr addrspace(5) %"105", align 4
  %22 = load i32, ptr addrspace(5) %"108", align 4
  %"176" = call <2 x i32> @__zluda_ptx_impl_shfl_sync_bfly_b32_pred(i32 %21, i32 %22, i32 31, i32 -1)
  %"162" = extractelement <2 x i32> %"176", i8 0
  %"177" = extractelement <2 x i32> %"176", i8 1
  %"146" = trunc i32 %"177" to i1
  store i32 %"162", ptr addrspace(5) %"109", align 4
  store i1 %"146", ptr addrspace(5) %"110", align 1
  %23 = load i1, ptr addrspace(5) %"110", align 1
  br i1 %23, label %"57", label %"56"

"56":                                             ; preds = %"55"
  %24 = load i32, ptr addrspace(5) %"109", align 4
  %"150" = add i32 %24, 1000
  store i32 %"150", ptr addrspace(5) %"109", align 4
  br label %"57"

"57":                                             ; preds = %"56", %"55"
  %25 = load i64, ptr addrspace(5) %"103", align 8
  %26 = load i32, ptr addrspace(5) %"109", align 4
  %"165" = inttoptr i64 %25 to ptr
  store i32 %26, ptr %"165", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
