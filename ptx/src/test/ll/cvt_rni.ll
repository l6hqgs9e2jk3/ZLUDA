; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @cvt_rni(ptr addrspace(4) byref(i64) %"79", ptr addrspace(4) byref(i64) %"80") #0 {
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca float, align 4, addrspace(5)
  %"84" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"78"

"78":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %2, ptr addrspace(5) %"81", align 8
  %3 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %3, ptr addrspace(5) %"82", align 8
  %4 = load i64, ptr addrspace(5) %"81", align 8
  %"99" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"99", align 4
  store float %5, ptr addrspace(5) %"83", align 4
  %6 = load i64, ptr addrspace(5) %"81", align 8
  %"100" = inttoptr i64 %6 to ptr
  %"75" = getelementptr inbounds i8, ptr %"100", i64 4
  %7 = load float, ptr %"75", align 4
  store float %7, ptr addrspace(5) %"84", align 4
  %8 = load float, ptr addrspace(5) %"83", align 4
  %9 = call float @llvm.roundeven.f32(float %8)
  store float %9, ptr addrspace(5) %"83", align 4
  %10 = load float, ptr addrspace(5) %"84", align 4
  %11 = call float @llvm.roundeven.f32(float %10)
  store float %11, ptr addrspace(5) %"84", align 4
  %12 = load i64, ptr addrspace(5) %"82", align 8
  %13 = load float, ptr addrspace(5) %"83", align 4
  %"101" = inttoptr i64 %12 to ptr
  store float %13, ptr %"101", align 4
  %14 = load i64, ptr addrspace(5) %"82", align 8
  %"102" = inttoptr i64 %14 to ptr
  %"77" = getelementptr inbounds i8, ptr %"102", i64 4
  %15 = load float, ptr addrspace(5) %"84", align 4
  store float %15, ptr %"77", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.roundeven.f32(float) #2

attributes #0 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
