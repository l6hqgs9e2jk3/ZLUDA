; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @reg_local(ptr addrspace(4) byref(i64) %"81", ptr addrspace(4) byref(i64) %"82") #0 {
  %"45" = alloca [8 x i8], align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"80"

"80":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %2, ptr addrspace(5) %"83", align 8
  %3 = load i64, ptr addrspace(4) %"82", align 8
  store i64 %3, ptr addrspace(5) %"84", align 8
  %4 = load i64, ptr addrspace(5) %"83", align 8
  %"95" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"95", align 8
  store i64 %5, ptr addrspace(5) %"85", align 8
  %6 = load i64, ptr addrspace(5) %"85", align 8
  %"75" = add i64 %6, 1
  %"96" = addrspacecast ptr addrspace(5) %"45" to ptr
  store i64 %"75", ptr %"96", align 8
  %"98" = addrspacecast ptr addrspace(5) %"45" to ptr
  %"77" = getelementptr inbounds i8, ptr %"98", i64 0
  %7 = load i64, ptr %"77", align 8
  store i64 %7, ptr addrspace(5) %"85", align 8
  %8 = load i64, ptr addrspace(5) %"84", align 8
  %"100" = inttoptr i64 %8 to ptr addrspace(1)
  %"79" = getelementptr inbounds i8, ptr addrspace(1) %"100", i64 0
  %9 = load i64, ptr addrspace(5) %"85", align 8
  store i64 %9, ptr addrspace(1) %"79", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
