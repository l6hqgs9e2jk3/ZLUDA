; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @ld_st_offset(ptr addrspace(4) byref(i64) %"79", ptr addrspace(4) byref(i64) %"80") #0 {
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca i32, align 4, addrspace(5)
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
  %"95" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"95", align 4
  store i32 %5, ptr addrspace(5) %"83", align 4
  %6 = load i64, ptr addrspace(5) %"81", align 8
  %"96" = inttoptr i64 %6 to ptr
  %"75" = getelementptr inbounds i8, ptr %"96", i64 4
  %7 = load i32, ptr %"75", align 4
  store i32 %7, ptr addrspace(5) %"84", align 4
  %8 = load i64, ptr addrspace(5) %"82", align 8
  %9 = load i32, ptr addrspace(5) %"84", align 4
  %"97" = inttoptr i64 %8 to ptr
  store i32 %9, ptr %"97", align 4
  %10 = load i64, ptr addrspace(5) %"82", align 8
  %"98" = inttoptr i64 %10 to ptr
  %"77" = getelementptr inbounds i8, ptr %"98", i64 4
  %11 = load i32, ptr addrspace(5) %"83", align 4
  store i32 %11, ptr %"77", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
