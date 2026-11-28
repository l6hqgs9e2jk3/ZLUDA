@foobar = addrspace(1) externally_initialized global [4 x i32] [i32 1, i32 0, i32 0, i32 0]

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @global_array(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"74"

"74":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  store i64 ptrtoint (ptr addrspace(1) @foobar to i64), ptr addrspace(5) %"77", align 8
  %2 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %2, ptr addrspace(5) %"78", align 8
  %3 = load i64, ptr addrspace(5) %"77", align 8
  %"87" = inttoptr i64 %3 to ptr addrspace(1)
  %4 = load i32, ptr addrspace(1) %"87", align 4
  store i32 %4, ptr addrspace(5) %"79", align 4
  %5 = load i64, ptr addrspace(5) %"78", align 8
  %6 = load i32, ptr addrspace(5) %"79", align 4
  %"88" = inttoptr i64 %5 to ptr addrspace(1)
  store i32 %6, ptr addrspace(1) %"88", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
