; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @stateful_ld_st_ntid(ptr addrspace(4) byref(i64) %"79", ptr addrspace(4) byref(i64) %"80") #1 {
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"77"

"77":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %2, ptr addrspace(5) %"81", align 8
  %3 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %3, ptr addrspace(5) %"82", align 8
  %4 = load i64, ptr addrspace(5) %"81", align 8
  %5 = inttoptr i64 %4 to ptr
  %6 = addrspacecast ptr %5 to ptr addrspace(1)
  %"88" = ptrtoint ptr addrspace(1) %6 to i64
  store i64 %"88", ptr addrspace(5) %"81", align 8
  %7 = load i64, ptr addrspace(5) %"82", align 8
  %8 = inttoptr i64 %7 to ptr
  %9 = addrspacecast ptr %8 to ptr addrspace(1)
  %"90" = ptrtoint ptr addrspace(1) %9 to i64
  store i64 %"90", ptr addrspace(5) %"82", align 8
  %"76" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"76", ptr addrspace(5) %"83", align 4
  %10 = load i32, ptr addrspace(5) %"83", align 4
  %"93" = zext i32 %10 to i64
  store i64 %"93", ptr addrspace(5) %"84", align 8
  %11 = load i64, ptr addrspace(5) %"81", align 8
  %12 = load i64, ptr addrspace(5) %"84", align 8
  %"107" = add i64 %11, %12
  store i64 %"107", ptr addrspace(5) %"81", align 8
  %13 = load i64, ptr addrspace(5) %"82", align 8
  %14 = load i64, ptr addrspace(5) %"84", align 8
  %"109" = add i64 %13, %14
  store i64 %"109", ptr addrspace(5) %"82", align 8
  %15 = load i64, ptr addrspace(5) %"81", align 8
  %"111" = inttoptr i64 %15 to ptr addrspace(1)
  %16 = load i64, ptr addrspace(1) %"111", align 8
  store i64 %16, ptr addrspace(5) %"85", align 8
  %17 = load i64, ptr addrspace(5) %"82", align 8
  %18 = load i64, ptr addrspace(5) %"85", align 8
  %"112" = inttoptr i64 %17 to ptr addrspace(1)
  store i64 %18, ptr addrspace(1) %"112", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
