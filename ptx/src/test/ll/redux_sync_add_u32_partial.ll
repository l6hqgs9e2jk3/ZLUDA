; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_redux_sync_add_u32(i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @redux_sync_add_u32_partial(ptr addrspace(4) byref(i64) %"86") #1 {
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i1, align 1, addrspace(5)
  %"102" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"84"

"84":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %2, ptr addrspace(5) %"89", align 8
  %"78" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"78", ptr addrspace(5) %"87", align 4
  %3 = load i32, ptr addrspace(5) %"87", align 4
  %"94" = urem i32 %3, 2
  store i32 %"94", ptr addrspace(5) %"90", align 4
  %4 = load i32, ptr addrspace(5) %"90", align 4
  %5 = icmp eq i32 %4, 0
  store i1 %5, ptr addrspace(5) %"91", align 1
  store i32 0, ptr addrspace(5) %"88", align 4
  %6 = load i1, ptr addrspace(5) %"91", align 1
  br i1 %6, label %"50", label %"51"

"50":                                             ; preds = %"84"
  %7 = load i32, ptr addrspace(5) %"87", align 4
  %"100" = call i32 @__zluda_ptx_impl_redux_sync_add_u32(i32 %7, i32 1431655765)
  store i32 %"100", ptr addrspace(5) %"88", align 4
  br label %"51"

"51":                                             ; preds = %"50", %"84"
  %8 = load i32, ptr addrspace(5) %"87", align 4
  %9 = zext i32 %8 to i64
  %"103" = mul i64 %9, 4
  store i64 %"103", ptr addrspace(5) %"102", align 8
  %10 = load i64, ptr addrspace(5) %"89", align 8
  %11 = load i64, ptr addrspace(5) %"102", align 8
  %"105" = add i64 %10, %11
  store i64 %"105", ptr addrspace(5) %"89", align 8
  %12 = load i64, ptr addrspace(5) %"89", align 8
  %13 = load i32, ptr addrspace(5) %"88", align 4
  %"110" = inttoptr i64 %12 to ptr
  store i32 %13, ptr %"110", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
