@shared_mem = external addrspace(3) global [0 x i32], align 4

; Function Attrs: denormal_fpenv(dynamic)
define hidden void @incr_shared_2_global() #0 {
  %"80" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"77"

"77":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(3) @shared_mem, align 8
  store i64 %2, ptr addrspace(5) %"80", align 8
  %3 = load i64, ptr addrspace(5) %"80", align 8
  %"82" = add i64 %3, 2
  store i64 %"82", ptr addrspace(5) %"80", align 8
  %4 = load i64, ptr addrspace(5) %"80", align 8
  store i64 %4, ptr addrspace(3) @shared_mem, align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @extern_shared_call(ptr addrspace(4) byref(i64) %"85", ptr addrspace(4) byref(i64) %"86") #2 {
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"78"

"78":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"85", align 8
  store i64 %2, ptr addrspace(5) %"87", align 8
  %3 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %3, ptr addrspace(5) %"88", align 8
  %4 = load i64, ptr addrspace(5) %"87", align 8
  %"100" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"100", align 8
  store i64 %5, ptr addrspace(5) %"89", align 8
  %6 = load i64, ptr addrspace(5) %"89", align 8
  store i64 %6, ptr addrspace(3) @shared_mem, align 8
  call void @incr_shared_2_global()
  br label %"79"

"79":                                             ; preds = %"78"
  %7 = load i64, ptr addrspace(3) @shared_mem, align 8
  store i64 %7, ptr addrspace(5) %"89", align 8
  %8 = load i64, ptr addrspace(5) %"88", align 8
  %9 = load i64, ptr addrspace(5) %"89", align 8
  %"103" = inttoptr i64 %8 to ptr addrspace(1)
  store i64 %9, ptr addrspace(1) %"103", align 8
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
