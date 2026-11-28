; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_match_any_sync_b32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @match_sync(ptr addrspace(4) byref(i64) %"81") #1 {
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i32, align 4, addrspace(5)
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"79"

"79":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %2, ptr addrspace(5) %"82", align 8
  %"75" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"75", ptr addrspace(5) %"84", align 4
  %3 = load i32, ptr addrspace(5) %"84", align 4
  %"102" = and i32 %3, 1
  store i32 %"102", ptr addrspace(5) %"85", align 4
  %4 = load i32, ptr addrspace(5) %"85", align 4
  %"104" = call i32 @__zluda_ptx_impl_match_any_sync_b32(i32 %4, i32 -1)
  store i32 %"104", ptr addrspace(5) %"86", align 4
  %5 = load i32, ptr addrspace(5) %"84", align 4
  %"93" = zext i32 %5 to i64
  store i64 %"93", ptr addrspace(5) %"83", align 8
  %6 = load i64, ptr addrspace(5) %"83", align 8
  %"95" = mul i64 %6, 4
  store i64 %"95", ptr addrspace(5) %"83", align 8
  %7 = load i64, ptr addrspace(5) %"82", align 8
  %8 = load i64, ptr addrspace(5) %"83", align 8
  %"97" = add i64 %7, %8
  store i64 %"97", ptr addrspace(5) %"82", align 8
  %9 = load i64, ptr addrspace(5) %"82", align 8
  %10 = load i32, ptr addrspace(5) %"86", align 4
  %"106" = inttoptr i64 %9 to ptr
  store i32 %10, ptr %"106", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
