; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mul_wide(ptr addrspace(4) byref(i64) %"78", ptr addrspace(4) byref(i64) %"79") #0 {
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"77"

"77":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %2, ptr addrspace(5) %"80", align 8
  %3 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %3, ptr addrspace(5) %"81", align 8
  %4 = load i64, ptr addrspace(5) %"80", align 8
  %"96" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i32, ptr addrspace(1) %"96", align 4
  store i32 %5, ptr addrspace(5) %"82", align 4
  %6 = load i64, ptr addrspace(5) %"80", align 8
  %"97" = inttoptr i64 %6 to ptr addrspace(1)
  %"76" = getelementptr inbounds i8, ptr addrspace(1) %"97", i64 4
  %7 = load i32, ptr addrspace(1) %"76", align 4
  store i32 %7, ptr addrspace(5) %"83", align 4
  %8 = load i32, ptr addrspace(5) %"82", align 4
  %9 = load i32, ptr addrspace(5) %"83", align 4
  %10 = sext i32 %8 to i64
  %11 = sext i32 %9 to i64
  %"91" = mul i64 %10, %11
  store i64 %"91", ptr addrspace(5) %"84", align 8
  %12 = load i64, ptr addrspace(5) %"81", align 8
  %13 = load i64, ptr addrspace(5) %"84", align 8
  %"98" = inttoptr i64 %12 to ptr
  store i64 %13, ptr %"98", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
