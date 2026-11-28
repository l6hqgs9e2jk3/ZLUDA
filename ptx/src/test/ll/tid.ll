; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @tid(ptr addrspace(4) byref(i64) %"77") #1 {
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i32, align 4, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i8, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"75"

"75":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"74" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"74", ptr addrspace(5) %"79", align 4
  %2 = load i32, ptr addrspace(5) %"79", align 4
  %"83" = zext i32 %2 to i64
  store i64 %"83", ptr addrspace(5) %"80", align 8
  %3 = load i32, ptr addrspace(5) %"79", align 4
  %"85" = trunc i32 %3 to i8
  store i8 %"85", ptr addrspace(5) %"81", align 1
  %4 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %4, ptr addrspace(5) %"78", align 8
  %5 = load i64, ptr addrspace(5) %"78", align 8
  %6 = load i64, ptr addrspace(5) %"80", align 8
  %"88" = add i64 %5, %6
  store i64 %"88", ptr addrspace(5) %"78", align 8
  %7 = load i64, ptr addrspace(5) %"78", align 8
  %8 = load i8, ptr addrspace(5) %"81", align 1
  %"93" = inttoptr i64 %7 to ptr
  store i8 %8, ptr %"93", align 1
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
