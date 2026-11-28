; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector4(ptr addrspace(4) byref(i64) %"76", ptr addrspace(4) byref(i64) %"77") #0 {
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca <4 x i32>, align 16, addrspace(5)
  %"81" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"75"

"75":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %2, ptr addrspace(5) %"78", align 8
  %3 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %3, ptr addrspace(5) %"79", align 8
  %4 = load i64, ptr addrspace(5) %"78", align 8
  %"90" = inttoptr i64 %4 to ptr
  %5 = load <4 x i32>, ptr %"90", align 16
  store <4 x i32> %5, ptr addrspace(5) %"80", align 16
  %6 = load <4 x i32>, ptr addrspace(5) %"80", align 16
  %"74" = extractelement <4 x i32> %6, i8 3
  store i32 %"74", ptr addrspace(5) %"81", align 4
  %7 = load i64, ptr addrspace(5) %"79", align 8
  %8 = load i32, ptr addrspace(5) %"81", align 4
  %"93" = inttoptr i64 %7 to ptr
  store i32 %8, ptr %"93", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
