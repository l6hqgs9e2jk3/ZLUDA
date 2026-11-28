@shared_mem = external addrspace(3) global [0 x i8], align 4

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shared_ptr_take_address(ptr addrspace(4) byref(i64) %"77", ptr addrspace(4) byref(i64) %"78") #0 {
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %2, ptr addrspace(5) %"79", align 8
  %3 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %3, ptr addrspace(5) %"80", align 8
  store i64 ptrtoint (ptr addrspace(3) @shared_mem to i64), ptr addrspace(5) %"81", align 8
  %4 = load i64, ptr addrspace(5) %"79", align 8
  %"96" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"96", align 8
  store i64 %5, ptr addrspace(5) %"82", align 8
  %6 = load i64, ptr addrspace(5) %"81", align 8
  %7 = load i64, ptr addrspace(5) %"82", align 8
  %"97" = inttoptr i64 %6 to ptr addrspace(3)
  store i64 %7, ptr addrspace(3) %"97", align 8
  %8 = load i64, ptr addrspace(5) %"81", align 8
  %"98" = inttoptr i64 %8 to ptr addrspace(3)
  %9 = load i64, ptr addrspace(3) %"98", align 8
  store i64 %9, ptr addrspace(5) %"83", align 8
  %10 = load i64, ptr addrspace(5) %"80", align 8
  %11 = load i64, ptr addrspace(5) %"83", align 8
  %"99" = inttoptr i64 %10 to ptr addrspace(1)
  store i64 %11, ptr addrspace(1) %"99", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
