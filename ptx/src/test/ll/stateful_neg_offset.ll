; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @stateful_neg_offset(ptr addrspace(4) byref(i64) %"77", ptr addrspace(4) byref(i64) %"78") #0 {
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %2, ptr addrspace(5) %"79", align 8
  %3 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %3, ptr addrspace(5) %"80", align 8
  %4 = load i64, ptr addrspace(5) %"79", align 8
  %5 = inttoptr i64 %4 to ptr
  %6 = addrspacecast ptr %5 to ptr addrspace(1)
  %"101" = ptrtoint ptr addrspace(1) %6 to i64
  store i64 %"101", ptr addrspace(5) %"81", align 8
  %7 = load i64, ptr addrspace(5) %"80", align 8
  %8 = inttoptr i64 %7 to ptr
  %9 = addrspacecast ptr %8 to ptr addrspace(1)
  %"103" = ptrtoint ptr addrspace(1) %9 to i64
  store i64 %"103", ptr addrspace(5) %"82", align 8
  %10 = load i64, ptr addrspace(5) %"81", align 8
  %11 = load i64, ptr addrspace(5) %"82", align 8
  %"91" = add i64 %10, %11
  store i64 %"91", ptr addrspace(5) %"83", align 8
  %12 = load i64, ptr addrspace(5) %"81", align 8
  %13 = load i64, ptr addrspace(5) %"82", align 8
  %"94" = sub i64 %12, %13
  store i64 %"94", ptr addrspace(5) %"83", align 8
  %14 = load i64, ptr addrspace(5) %"81", align 8
  %"105" = inttoptr i64 %14 to ptr addrspace(1)
  %15 = load i64, ptr addrspace(1) %"105", align 8
  store i64 %15, ptr addrspace(5) %"84", align 8
  %16 = load i64, ptr addrspace(5) %"82", align 8
  %17 = load i64, ptr addrspace(5) %"84", align 8
  %"106" = inttoptr i64 %16 to ptr addrspace(1)
  store i64 %17, ptr addrspace(1) %"106", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
