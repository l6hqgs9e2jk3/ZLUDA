; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @cvta(ptr addrspace(4) byref(i64) %"74", ptr addrspace(4) byref(i64) %"75") #0 {
  %"76" = alloca i64, align 8, addrspace(5)
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"73"

"73":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"74", align 8
  store i64 %2, ptr addrspace(5) %"76", align 8
  %3 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %3, ptr addrspace(5) %"77", align 8
  %4 = load i64, ptr addrspace(5) %"76", align 8
  %5 = inttoptr i64 %4 to ptr
  %6 = addrspacecast ptr %5 to ptr addrspace(1)
  %"89" = ptrtoint ptr addrspace(1) %6 to i64
  store i64 %"89", ptr addrspace(5) %"76", align 8
  %7 = load i64, ptr addrspace(5) %"77", align 8
  %8 = inttoptr i64 %7 to ptr
  %9 = addrspacecast ptr %8 to ptr addrspace(1)
  %"91" = ptrtoint ptr addrspace(1) %9 to i64
  store i64 %"91", ptr addrspace(5) %"77", align 8
  %10 = load i64, ptr addrspace(5) %"76", align 8
  %"93" = inttoptr i64 %10 to ptr addrspace(1)
  %11 = load float, ptr addrspace(1) %"93", align 4
  store float %11, ptr addrspace(5) %"78", align 4
  %12 = load i64, ptr addrspace(5) %"77", align 8
  %13 = load float, ptr addrspace(5) %"78", align 4
  %"94" = inttoptr i64 %12 to ptr addrspace(1)
  store float %13, ptr addrspace(1) %"94", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
