; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @rsqrt(ptr addrspace(4) byref(i64) %"74", ptr addrspace(4) byref(i64) %"75") #0 {
  %"76" = alloca i64, align 8, addrspace(5)
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca double, align 8, addrspace(5)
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
  %"87" = inttoptr i64 %4 to ptr
  %5 = load double, ptr %"87", align 8
  store double %5, ptr addrspace(5) %"78", align 8
  %6 = load double, ptr addrspace(5) %"78", align 8
  %"83" = call double @llvm.amdgcn.rsq.f64(double %6)
  store double %"83", ptr addrspace(5) %"78", align 8
  %7 = load i64, ptr addrspace(5) %"77", align 8
  %8 = load double, ptr addrspace(5) %"78", align 8
  %"88" = inttoptr i64 %7 to ptr
  store double %8, ptr %"88", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.amdgcn.rsq.f64(double) #2

attributes #0 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
