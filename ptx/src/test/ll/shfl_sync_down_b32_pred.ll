; Function Attrs: denormal_fpenv(dynamic)
declare hidden <2 x i32> @__zluda_ptx_impl_shfl_sync_down_b32_pred(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shfl_sync_down_b32_pred(ptr addrspace(4) byref(i64) %"85") #1 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"83"

"83":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"85", align 8
  store i64 %2, ptr addrspace(5) %"86", align 8
  %"77" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"77", ptr addrspace(5) %"88", align 4
  %3 = load i32, ptr addrspace(5) %"88", align 4
  %"111" = call <2 x i32> @__zluda_ptx_impl_shfl_sync_down_b32_pred(i32 %3, i32 3, i32 31, i32 -1)
  %"108" = extractelement <2 x i32> %"111", i8 0
  %"112" = extractelement <2 x i32> %"111", i8 1
  %"94" = trunc i32 %"112" to i1
  store i32 %"108", ptr addrspace(5) %"89", align 4
  store i1 %"94", ptr addrspace(5) %"90", align 1
  %4 = load i1, ptr addrspace(5) %"90", align 1
  br i1 %4, label %"50", label %"49"

"49":                                             ; preds = %"83"
  %5 = load i32, ptr addrspace(5) %"89", align 4
  %"97" = add i32 %5, 1000
  store i32 %"97", ptr addrspace(5) %"89", align 4
  br label %"50"

"50":                                             ; preds = %"49", %"83"
  %6 = load i32, ptr addrspace(5) %"88", align 4
  %"99" = zext i32 %6 to i64
  store i64 %"99", ptr addrspace(5) %"87", align 8
  %7 = load i64, ptr addrspace(5) %"87", align 8
  %"101" = mul i64 %7, 4
  store i64 %"101", ptr addrspace(5) %"87", align 8
  %8 = load i64, ptr addrspace(5) %"86", align 8
  %9 = load i64, ptr addrspace(5) %"87", align 8
  %"103" = add i64 %8, %9
  store i64 %"103", ptr addrspace(5) %"86", align 8
  %10 = load i64, ptr addrspace(5) %"86", align 8
  %11 = load i32, ptr addrspace(5) %"89", align 4
  %"110" = inttoptr i64 %10 to ptr
  store i32 %11, ptr %"110", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
