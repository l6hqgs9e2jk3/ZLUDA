; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @fma(ptr addrspace(4) byref(i64) %"80", ptr addrspace(4) byref(i64) %"81") #0 {
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca float, align 4, addrspace(5)
  %"85" = alloca float, align 4, addrspace(5)
  %"86" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"79"

"79":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %2, ptr addrspace(5) %"82", align 8
  %3 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %3, ptr addrspace(5) %"83", align 8
  %4 = load i64, ptr addrspace(5) %"82", align 8
  %"101" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"101", align 4
  store float %5, ptr addrspace(5) %"84", align 4
  %6 = load i64, ptr addrspace(5) %"82", align 8
  %"102" = inttoptr i64 %6 to ptr
  %"76" = getelementptr inbounds i8, ptr %"102", i64 4
  %7 = load float, ptr %"76", align 4
  store float %7, ptr addrspace(5) %"85", align 4
  %8 = load i64, ptr addrspace(5) %"82", align 8
  %"103" = inttoptr i64 %8 to ptr
  %"78" = getelementptr inbounds i8, ptr %"103", i64 8
  %9 = load float, ptr %"78", align 4
  store float %9, ptr addrspace(5) %"86", align 4
  %10 = load float, ptr addrspace(5) %"84", align 4
  %11 = load float, ptr addrspace(5) %"85", align 4
  %12 = load float, ptr addrspace(5) %"86", align 4
  %"95" = call float @llvm.fma.f32(float %10, float %11, float %12)
  store float %"95", ptr addrspace(5) %"84", align 4
  %13 = load i64, ptr addrspace(5) %"83", align 8
  %14 = load float, ptr addrspace(5) %"84", align 4
  %"104" = inttoptr i64 %13 to ptr
  store float %14, ptr %"104", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #2

attributes #0 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
