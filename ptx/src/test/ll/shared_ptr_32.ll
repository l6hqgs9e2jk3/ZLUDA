@shared_mem1 = external addrspace(3) global [128 x i8], align 4

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shared_ptr_32(ptr addrspace(4) byref(i64) %"79", ptr addrspace(4) byref(i64) %"80") #0 {
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"78"

"78":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %2, ptr addrspace(5) %"81", align 8
  %3 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %3, ptr addrspace(5) %"82", align 8
  store i32 ptrtoint (ptr addrspace(3) @shared_mem1 to i32), ptr addrspace(5) %"83", align 4
  %4 = load i64, ptr addrspace(5) %"81", align 8
  %"98" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"98", align 8
  store i64 %5, ptr addrspace(5) %"84", align 8
  %6 = load i32, ptr addrspace(5) %"83", align 4
  %7 = load i64, ptr addrspace(5) %"84", align 8
  %"99" = inttoptr i32 %6 to ptr addrspace(3)
  store i64 %7, ptr addrspace(3) %"99", align 8
  %8 = load i32, ptr addrspace(5) %"83", align 4
  %"100" = inttoptr i32 %8 to ptr addrspace(3)
  %"77" = getelementptr inbounds i8, ptr addrspace(3) %"100", i64 0
  %9 = load i64, ptr addrspace(3) %"77", align 8
  store i64 %9, ptr addrspace(5) %"85", align 8
  %10 = load i64, ptr addrspace(5) %"82", align 8
  %11 = load i64, ptr addrspace(5) %"85", align 8
  %"101" = inttoptr i64 %10 to ptr addrspace(1)
  store i64 %11, ptr addrspace(1) %"101", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
