; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_shfl_sync_bfly_b32(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_shfl_sync_down_b32(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_shfl_sync_idx_b32(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_shfl_sync_up_b32(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shfl_sync_mode_b32(ptr addrspace(4) byref(i64) %"91") #1 {
  %"92" = alloca i64, align 8, addrspace(5)
  %"93" = alloca i64, align 8, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  %"95" = alloca i32, align 4, addrspace(5)
  %"96" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"89"

"89":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"91", align 8
  store i64 %2, ptr addrspace(5) %"92", align 8
  %"75" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"75", ptr addrspace(5) %"94", align 4
  %3 = load i32, ptr addrspace(5) %"94", align 4
  %"127" = call i32 @__zluda_ptx_impl_shfl_sync_up_b32(i32 %3, i32 3, i32 7680, i32 -1)
  store i32 %"127", ptr addrspace(5) %"95", align 4
  %4 = load i32, ptr addrspace(5) %"95", align 4
  store i32 %4, ptr addrspace(5) %"96", align 4
  %5 = load i32, ptr addrspace(5) %"94", align 4
  %"129" = call i32 @__zluda_ptx_impl_shfl_sync_down_b32(i32 %5, i32 3, i32 7199, i32 -1)
  store i32 %"129", ptr addrspace(5) %"95", align 4
  %6 = load i32, ptr addrspace(5) %"96", align 4
  %7 = load i32, ptr addrspace(5) %"95", align 4
  %"105" = add i32 %6, %7
  store i32 %"105", ptr addrspace(5) %"96", align 4
  %8 = load i32, ptr addrspace(5) %"94", align 4
  %"131" = call i32 @__zluda_ptx_impl_shfl_sync_bfly_b32(i32 %8, i32 3, i32 6175, i32 -1)
  store i32 %"131", ptr addrspace(5) %"95", align 4
  %9 = load i32, ptr addrspace(5) %"96", align 4
  %10 = load i32, ptr addrspace(5) %"95", align 4
  %"110" = add i32 %9, %10
  store i32 %"110", ptr addrspace(5) %"96", align 4
  %11 = load i32, ptr addrspace(5) %"94", align 4
  %"133" = call i32 @__zluda_ptx_impl_shfl_sync_idx_b32(i32 %11, i32 3, i32 4127, i32 -1)
  store i32 %"133", ptr addrspace(5) %"95", align 4
  %12 = load i32, ptr addrspace(5) %"96", align 4
  %13 = load i32, ptr addrspace(5) %"95", align 4
  %"115" = add i32 %12, %13
  store i32 %"115", ptr addrspace(5) %"96", align 4
  %14 = load i32, ptr addrspace(5) %"94", align 4
  %"118" = zext i32 %14 to i64
  store i64 %"118", ptr addrspace(5) %"93", align 8
  %15 = load i64, ptr addrspace(5) %"93", align 8
  %"120" = mul i64 %15, 4
  store i64 %"120", ptr addrspace(5) %"93", align 8
  %16 = load i64, ptr addrspace(5) %"92", align 8
  %17 = load i64, ptr addrspace(5) %"93", align 8
  %"122" = add i64 %16, %17
  store i64 %"122", ptr addrspace(5) %"92", align 8
  %18 = load i64, ptr addrspace(5) %"92", align 8
  %19 = load i32, ptr addrspace(5) %"96", align 4
  %"135" = inttoptr i64 %18 to ptr
  store i32 %19, ptr %"135", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
