; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @cvt_f64_f32(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca float, align 4, addrspace(5)
  %"80" = alloca double, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"74"

"74":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %2, ptr addrspace(5) %"77", align 8
  %3 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %3, ptr addrspace(5) %"78", align 8
  %4 = load i64, ptr addrspace(5) %"77", align 8
  %"89" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load float, ptr addrspace(1) %"89", align 4
  store float %5, ptr addrspace(5) %"79", align 4
  %6 = load float, ptr addrspace(5) %"79", align 4
  %"85" = fpext float %6 to double
  store double %"85", ptr addrspace(5) %"80", align 8
  %7 = load i64, ptr addrspace(5) %"78", align 8
  %8 = load double, ptr addrspace(5) %"80", align 8
  %"90" = inttoptr i64 %7 to ptr
  store double %8, ptr %"90", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
