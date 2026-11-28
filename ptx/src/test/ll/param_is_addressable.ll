; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @param_is_addressable(ptr addrspace(4) byref(i64) %"74", ptr addrspace(4) byref(i64) %"75") #0 {
  %"76" = alloca i64, align 8, addrspace(5)
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"73"

"73":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"74", align 8
  store i64 %2, ptr addrspace(5) %"76", align 8
  %3 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %3, ptr addrspace(5) %"77", align 8
  %"90" = ptrtoint ptr addrspace(4) %"74" to i64
  %4 = inttoptr i64 %"90" to ptr addrspace(4)
  %5 = addrspacecast ptr addrspace(4) %4 to ptr
  %"81" = ptrtoint ptr %5 to i64
  store i64 %"81", ptr addrspace(5) %"78", align 8
  %6 = load i64, ptr addrspace(5) %"78", align 8
  %"91" = inttoptr i64 %6 to ptr
  %7 = load i64, ptr %"91", align 8
  store i64 %7, ptr addrspace(5) %"78", align 8
  %8 = load i64, ptr addrspace(5) %"78", align 8
  %9 = load i64, ptr addrspace(5) %"76", align 8
  %"92" = sub i64 %8, %9
  store i64 %"92", ptr addrspace(5) %"78", align 8
  %10 = load i64, ptr addrspace(5) %"77", align 8
  %11 = load i64, ptr addrspace(5) %"78", align 8
  %"94" = inttoptr i64 %10 to ptr
  store i64 %11, ptr %"94", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
