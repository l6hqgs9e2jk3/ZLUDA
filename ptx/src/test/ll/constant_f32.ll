; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @constant_f32(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca float, align 4, addrspace(5)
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
  %"88" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"88", align 4
  store float %5, ptr addrspace(5) %"79", align 4
  %6 = load float, ptr addrspace(5) %"79", align 4
  %"84" = fmul float %6, 5.000000e-01
  store float %"84", ptr addrspace(5) %"79", align 4
  %7 = load i64, ptr addrspace(5) %"78", align 8
  %8 = load float, ptr addrspace(5) %"79", align 4
  %"89" = inttoptr i64 %7 to ptr
  store float %8, ptr %"89", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
