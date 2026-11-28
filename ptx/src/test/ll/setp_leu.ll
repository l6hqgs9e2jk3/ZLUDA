; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @setp_leu(ptr addrspace(4) byref(i64) %"83", ptr addrspace(4) byref(i64) %"84") #0 {
  %"85" = alloca i64, align 8, addrspace(5)
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca float, align 4, addrspace(5)
  %"88" = alloca float, align 4, addrspace(5)
  %"89" = alloca float, align 4, addrspace(5)
  %"90" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"82"

"82":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"83", align 8
  store i64 %2, ptr addrspace(5) %"85", align 8
  %3 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %3, ptr addrspace(5) %"86", align 8
  %4 = load i64, ptr addrspace(5) %"85", align 8
  %"108" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"108", align 4
  store float %5, ptr addrspace(5) %"87", align 4
  %6 = load i64, ptr addrspace(5) %"85", align 8
  %"109" = inttoptr i64 %6 to ptr
  %"81" = getelementptr inbounds i8, ptr %"109", i64 4
  %7 = load float, ptr %"81", align 4
  store float %7, ptr addrspace(5) %"88", align 4
  %8 = load float, ptr addrspace(5) %"87", align 4
  %9 = load float, ptr addrspace(5) %"88", align 4
  %10 = fcmp ule float %8, %9
  store i1 %10, ptr addrspace(5) %"90", align 1
  %11 = load i1, ptr addrspace(5) %"90", align 1
  br i1 %11, label %"51", label %"52"

"51":                                             ; preds = %"82"
  %12 = load float, ptr addrspace(5) %"87", align 4
  store float %12, ptr addrspace(5) %"89", align 4
  br label %"52"

"52":                                             ; preds = %"51", %"82"
  %13 = load i1, ptr addrspace(5) %"90", align 1
  br i1 %13, label %"54", label %"53"

"53":                                             ; preds = %"52"
  %14 = load float, ptr addrspace(5) %"88", align 4
  store float %14, ptr addrspace(5) %"89", align 4
  br label %"54"

"54":                                             ; preds = %"53", %"52"
  %15 = load i64, ptr addrspace(5) %"86", align 8
  %16 = load float, ptr addrspace(5) %"89", align 4
  %"110" = inttoptr i64 %15 to ptr
  store float %16, ptr %"110", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
