; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @malformed_label(ptr addrspace(4) byref(i64) %"78", ptr addrspace(4) byref(i64) %"79") #0 {
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %2, ptr addrspace(5) %"80", align 8
  %3 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %3, ptr addrspace(5) %"81", align 8
  br label %"45"

"45":                                             ; preds = %"76"
  %4 = load i64, ptr addrspace(5) %"80", align 8
  %"92" = inttoptr i64 %4 to ptr
  %5 = load i64, ptr %"92", align 8
  store i64 %5, ptr addrspace(5) %"82", align 8
  %6 = load i64, ptr addrspace(5) %"82", align 8
  %"88" = add i64 %6, 1
  store i64 %"88", ptr addrspace(5) %"83", align 8
  %7 = load i64, ptr addrspace(5) %"81", align 8
  %8 = load i64, ptr addrspace(5) %"83", align 8
  %"93" = inttoptr i64 %7 to ptr
  store i64 %8, ptr %"93", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
