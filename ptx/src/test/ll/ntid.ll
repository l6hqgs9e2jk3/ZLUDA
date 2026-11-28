; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_ntid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @ntid(ptr addrspace(4) byref(i64) %"78", ptr addrspace(4) byref(i64) %"79") #1 {
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %2, ptr addrspace(5) %"80", align 8
  %3 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %3, ptr addrspace(5) %"81", align 8
  %4 = load i64, ptr addrspace(5) %"80", align 8
  %"94" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"94", align 4
  store i32 %5, ptr addrspace(5) %"82", align 4
  %"75" = call i32 @__zluda_ptx_impl_sreg_ntid(i8 0)
  store i32 %"75", ptr addrspace(5) %"83", align 4
  %6 = load i32, ptr addrspace(5) %"82", align 4
  %7 = load i32, ptr addrspace(5) %"83", align 4
  %"89" = add i32 %6, %7
  store i32 %"89", ptr addrspace(5) %"82", align 4
  %8 = load i64, ptr addrspace(5) %"81", align 8
  %9 = load i32, ptr addrspace(5) %"82", align 4
  %"95" = inttoptr i64 %8 to ptr
  store i32 %9, ptr %"95", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
