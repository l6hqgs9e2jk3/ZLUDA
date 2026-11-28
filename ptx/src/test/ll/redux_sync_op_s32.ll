; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_add_s32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_max_s32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_min_s32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @redux_sync_op_s32(ptr addrspace(4) byref(i64) %"86") #1 {
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i64, align 8, addrspace(5)
  %"110" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"84"

"84":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %2, ptr addrspace(5) %"93", align 8
  %"78" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"78", ptr addrspace(5) %"87", align 4
  %3 = load i32, ptr addrspace(5) %"87", align 4
  %"96" = sub i32 %3, 5
  store i32 %"96", ptr addrspace(5) %"88", align 4
  %4 = load i32, ptr addrspace(5) %"88", align 4
  %"98" = call i32 @__zluda_ptx_impl_redux_sync_add_s32(i32 %4, i32 -1)
  store i32 %"98", ptr addrspace(5) %"89", align 4
  %5 = load i32, ptr addrspace(5) %"88", align 4
  %"100" = call i32 @__zluda_ptx_impl_redux_sync_min_s32(i32 %5, i32 -1)
  store i32 %"100", ptr addrspace(5) %"90", align 4
  %6 = load i32, ptr addrspace(5) %"88", align 4
  %"102" = call i32 @__zluda_ptx_impl_redux_sync_max_s32(i32 %6, i32 -1)
  store i32 %"102", ptr addrspace(5) %"91", align 4
  %7 = load i32, ptr addrspace(5) %"89", align 4
  %8 = load i32, ptr addrspace(5) %"90", align 4
  %"104" = add i32 %7, %8
  store i32 %"104", ptr addrspace(5) %"92", align 4
  %9 = load i32, ptr addrspace(5) %"92", align 4
  %10 = load i32, ptr addrspace(5) %"91", align 4
  %"107" = add i32 %9, %10
  store i32 %"107", ptr addrspace(5) %"92", align 4
  %11 = load i32, ptr addrspace(5) %"87", align 4
  %12 = zext i32 %11 to i64
  %"111" = mul i64 %12, 4
  store i64 %"111", ptr addrspace(5) %"110", align 8
  %13 = load i64, ptr addrspace(5) %"93", align 8
  %14 = load i64, ptr addrspace(5) %"110", align 8
  %"113" = add i64 %13, %14
  store i64 %"113", ptr addrspace(5) %"93", align 8
  %15 = load i64, ptr addrspace(5) %"93", align 8
  %16 = load i32, ptr addrspace(5) %"92", align 4
  %"119" = inttoptr i64 %15 to ptr
  store i32 %16, ptr %"119", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
