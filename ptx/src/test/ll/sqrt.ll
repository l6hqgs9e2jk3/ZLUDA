; Function Attrs: denormal_fpenv(dynamic)
declare hidden float @__zluda_ptx_impl_sqrt_approx_f32(float) #0

; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @sqrt(ptr addrspace(4) byref(i64) %"74", ptr addrspace(4) byref(i64) %"75") #1 {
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
  %"87" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"87", align 4
  store float %5, ptr addrspace(5) %"78", align 4
  %6 = load float, ptr addrspace(5) %"78", align 4
  %"83" = call float @__zluda_ptx_impl_sqrt_approx_f32(float %6)
  store float %"83", ptr addrspace(5) %"78", align 4
  %7 = load i64, ptr addrspace(5) %"77", align 8
  %8 = load float, ptr addrspace(5) %"78", align 4
  %"88" = inttoptr i64 %7 to ptr
  store float %8, ptr %"88", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
