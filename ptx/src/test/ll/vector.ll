; Function Attrs: denormal_fpenv(dynamic)
define hidden <2 x i32> @impl(<2 x i32> %"44") #0 {
  %"91" = alloca <2 x i32>, align 8, addrspace(5)
  %"92" = alloca <2 x i32>, align 8, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"88"

"88":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"82" = extractelement <2 x i32> %"44", i8 0
  store i32 %"82", ptr addrspace(5) %"93", align 4
  %"83" = extractelement <2 x i32> %"44", i8 1
  store i32 %"83", ptr addrspace(5) %"94", align 4
  %2 = load i32, ptr addrspace(5) %"93", align 4
  %3 = load i32, ptr addrspace(5) %"94", align 4
  %"97" = add i32 %2, %3
  store i32 %"97", ptr addrspace(5) %"94", align 4
  %4 = load i32, ptr addrspace(5) %"94", align 4
  %5 = load <2 x i32>, ptr addrspace(5) %"92", align 8
  %"101" = insertelement <2 x i32> %5, i32 %4, i8 0
  store <2 x i32> %"101", ptr addrspace(5) %"92", align 8
  %6 = load i32, ptr addrspace(5) %"94", align 4
  %7 = load <2 x i32>, ptr addrspace(5) %"92", align 8
  %"104" = insertelement <2 x i32> %7, i32 %6, i8 1
  store <2 x i32> %"104", ptr addrspace(5) %"92", align 8
  %8 = load <2 x i32>, ptr addrspace(5) %"92", align 8
  %"87" = extractelement <2 x i32> %8, i8 1
  %9 = load <2 x i32>, ptr addrspace(5) %"92", align 8
  %"107" = insertelement <2 x i32> %9, i32 %"87", i8 0
  store <2 x i32> %"107", ptr addrspace(5) %"92", align 8
  %10 = load <2 x i32>, ptr addrspace(5) %"92", align 8
  store <2 x i32> %10, ptr addrspace(5) %"91", align 8
  %11 = load <2 x i32>, ptr addrspace(5) %"91", align 8
  ret <2 x i32> %11
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector(ptr addrspace(4) byref(i64) %"111", ptr addrspace(4) byref(i64) %"112") #2 {
  %"113" = alloca i64, align 8, addrspace(5)
  %"114" = alloca i64, align 8, addrspace(5)
  %"115" = alloca <2 x i32>, align 8, addrspace(5)
  %"116" = alloca i32, align 4, addrspace(5)
  %"117" = alloca i32, align 4, addrspace(5)
  %"118" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"89"

"89":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"111", align 8
  store i64 %2, ptr addrspace(5) %"113", align 8
  %3 = load i64, ptr addrspace(4) %"112", align 8
  store i64 %3, ptr addrspace(5) %"114", align 8
  %4 = load i64, ptr addrspace(5) %"113", align 8
  %"129" = inttoptr i64 %4 to ptr
  %5 = load <2 x i32>, ptr %"129", align 8
  store <2 x i32> %5, ptr addrspace(5) %"115", align 8
  %6 = load <2 x i32>, ptr addrspace(5) %"115", align 8
  %"123" = call <2 x i32> @impl(<2 x i32> %6)
  store <2 x i32> %"123", ptr addrspace(5) %"115", align 8
  br label %"90"

"90":                                             ; preds = %"89"
  %7 = load <2 x i32>, ptr addrspace(5) %"115", align 8
  %"130" = bitcast <2 x i32> %7 to i64
  store i64 %"130", ptr addrspace(5) %"118", align 8
  %8 = load i64, ptr addrspace(5) %"114", align 8
  %9 = load <2 x i32>, ptr addrspace(5) %"115", align 8
  %"131" = inttoptr i64 %8 to ptr
  store <2 x i32> %9, ptr %"131", align 8
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
