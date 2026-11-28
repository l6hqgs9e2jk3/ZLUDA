; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @sign_extend(ptr addrspace(4) byref(i64) %"74", ptr addrspace(4) byref(i64) %"75") #0 {
  %"76" = alloca i64, align 8, addrspace(5)
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"73"

"73":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"74", align 8
  store i64 %2, ptr addrspace(5) %"76", align 8
  %3 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %3, ptr addrspace(5) %"77", align 8
  %4 = load i64, ptr addrspace(5) %"76", align 8
  %"86" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"86", align 2
  %"81" = sext i16 %5 to i32
  store i32 %"81", ptr addrspace(5) %"78", align 4
  %6 = load i64, ptr addrspace(5) %"77", align 8
  %7 = load i32, ptr addrspace(5) %"78", align 4
  %"87" = inttoptr i64 %6 to ptr
  store i32 %7, ptr %"87", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
