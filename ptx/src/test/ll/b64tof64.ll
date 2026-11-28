; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @b64tof64(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca double, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"74"

"74":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load double, ptr addrspace(4) %"75", align 8
  store double %2, ptr addrspace(5) %"77", align 8
  %3 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %3, ptr addrspace(5) %"79", align 8
  %4 = load double, ptr addrspace(5) %"77", align 8
  %"90" = bitcast double %4 to i64
  store i64 %"90", ptr addrspace(5) %"78", align 8
  %5 = load i64, ptr addrspace(5) %"78", align 8
  %"91" = inttoptr i64 %5 to ptr
  %6 = load i64, ptr %"91", align 8
  store i64 %6, ptr addrspace(5) %"80", align 8
  %7 = load i64, ptr addrspace(5) %"79", align 8
  %8 = load i64, ptr addrspace(5) %"80", align 8
  %"92" = inttoptr i64 %7 to ptr
  store i64 %8, ptr %"92", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
