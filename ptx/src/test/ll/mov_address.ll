; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mov_address(ptr addrspace(4) byref(i64) %"73", ptr addrspace(4) byref(i64) %"74") #0 {
  %"45" = alloca [8 x i8], align 1, addrspace(5)
  %"75" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"72"

"72":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"77" = ptrtoint ptr addrspace(5) %"45" to i64
  store i64 %"77", ptr addrspace(5) %"75", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
