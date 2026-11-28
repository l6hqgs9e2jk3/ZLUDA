; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_add_u32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_max_u32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_min_u32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @redux_sync_op_u32(ptr addrspace(4) byref(i64) %"84") #1 {
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"105" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"82"

"82":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %2, ptr addrspace(5) %"90", align 8
  %"77" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"77", ptr addrspace(5) %"85", align 4
  %3 = load i32, ptr addrspace(5) %"85", align 4
  %"93" = call i32 @__zluda_ptx_impl_redux_sync_add_u32(i32 %3, i32 -1)
  store i32 %"93", ptr addrspace(5) %"86", align 4
  %4 = load i32, ptr addrspace(5) %"85", align 4
  %"95" = call i32 @__zluda_ptx_impl_redux_sync_min_u32(i32 %4, i32 -1)
  store i32 %"95", ptr addrspace(5) %"87", align 4
  %5 = load i32, ptr addrspace(5) %"85", align 4
  %"97" = call i32 @__zluda_ptx_impl_redux_sync_max_u32(i32 %5, i32 -1)
  store i32 %"97", ptr addrspace(5) %"88", align 4
  %6 = load i32, ptr addrspace(5) %"86", align 4
  %7 = load i32, ptr addrspace(5) %"87", align 4
  %"99" = add i32 %6, %7
  store i32 %"99", ptr addrspace(5) %"89", align 4
  %8 = load i32, ptr addrspace(5) %"89", align 4
  %9 = load i32, ptr addrspace(5) %"88", align 4
  %"102" = add i32 %8, %9
  store i32 %"102", ptr addrspace(5) %"89", align 4
  %10 = load i32, ptr addrspace(5) %"85", align 4
  %11 = zext i32 %10 to i64
  %"106" = mul i64 %11, 4
  store i64 %"106", ptr addrspace(5) %"105", align 8
  %12 = load i64, ptr addrspace(5) %"90", align 8
  %13 = load i64, ptr addrspace(5) %"105", align 8
  %"108" = add i64 %12, %13
  store i64 %"108", ptr addrspace(5) %"90", align 8
  %14 = load i64, ptr addrspace(5) %"90", align 8
  %15 = load i32, ptr addrspace(5) %"89", align 4
  %"113" = inttoptr i64 %14 to ptr
  store i32 %15, ptr %"113", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
