; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @ld_st_implicit(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"74"

"74":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %2, ptr addrspace(5) %"77", align 8
  %3 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %3, ptr addrspace(5) %"78", align 8
  store i64 81985529216486895, ptr addrspace(5) %"79", align 8
  %4 = load i64, ptr addrspace(5) %"77", align 8
  %"88" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load float, ptr addrspace(1) %"88", align 4
  %6 = bitcast float %5 to i32
  %"83" = zext i32 %6 to i64
  store i64 %"83", ptr addrspace(5) %"79", align 8
  %7 = load i64, ptr addrspace(5) %"78", align 8
  %8 = load i64, ptr addrspace(5) %"79", align 8
  %"89" = inttoptr i64 %7 to ptr addrspace(1)
  %9 = trunc i64 %8 to i32
  %"90" = bitcast i32 %9 to float
  store float %"90", ptr addrspace(1) %"89", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
