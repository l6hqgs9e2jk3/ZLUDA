; Function Attrs: denormal_fpenv(dynamic)
define hidden i64 @incr(i64 %"87") #0 {
  %"107" = alloca i64, align 8, addrspace(5)
  %"108" = alloca i64, align 8, addrspace(5)
  %"109" = alloca i64, align 8, addrspace(5)
  %"110" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"90"

"90":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  store i64 %"87", ptr addrspace(5) %"109", align 8
  %2 = load i64, ptr addrspace(5) %"109", align 8
  store i64 %2, ptr addrspace(5) %"110", align 8
  %3 = load i64, ptr addrspace(5) %"110", align 8
  %"112" = add i64 %3, 1
  store i64 %"112", ptr addrspace(5) %"110", align 8
  %4 = load i64, ptr addrspace(5) %"110", align 8
  store i64 %4, ptr addrspace(5) %"108", align 8
  %5 = load i64, ptr addrspace(5) %"108", align 8
  store i64 %5, ptr addrspace(5) %"107", align 8
  %6 = load i64, ptr addrspace(5) %"107", align 8
  ret i64 %6
}

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @call(ptr addrspace(4) byref(i64) %"92", ptr addrspace(4) byref(i64) %"93") #1 {
  %"94" = alloca i64, align 8, addrspace(5)
  %"95" = alloca i64, align 8, addrspace(5)
  %"96" = alloca i64, align 8, addrspace(5)
  %"101" = alloca i64, align 8, addrspace(5)
  %"102" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"88"

"88":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"92", align 8
  store i64 %2, ptr addrspace(5) %"94", align 8
  %3 = load i64, ptr addrspace(4) %"93", align 8
  store i64 %3, ptr addrspace(5) %"95", align 8
  %4 = load i64, ptr addrspace(5) %"94", align 8
  %"116" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"116", align 8
  store i64 %5, ptr addrspace(5) %"96", align 8
  %6 = load i64, ptr addrspace(5) %"96", align 8
  store i64 %6, ptr addrspace(5) %"101", align 8
  %7 = load i64, ptr addrspace(5) %"101", align 8
  %"85" = call i64 @incr(i64 %7)
  br label %"89"

"89":                                             ; preds = %"88"
  store i64 %"85", ptr addrspace(5) %"102", align 8
  %8 = load i64, ptr addrspace(5) %"102", align 8
  store i64 %8, ptr addrspace(5) %"96", align 8
  %9 = load i64, ptr addrspace(5) %"95", align 8
  %10 = load i64, ptr addrspace(5) %"96", align 8
  %"119" = inttoptr i64 %9 to ptr addrspace(1)
  store i64 %10, ptr addrspace(1) %"119", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
