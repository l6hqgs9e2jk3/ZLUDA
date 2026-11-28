; Function Attrs: denormal_fpenv(dynamic)
declare hidden i1 @__zluda_ptx_impl_vote_sync_any_pred_negate(i1, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vote_any(ptr addrspace(4) byref(i64) %"84") #1 {
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i1, align 1, addrspace(5)
  %"87" = alloca i1, align 1, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"98" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"82"

"82":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %2, ptr addrspace(5) %"89", align 8
  %"76" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"76", ptr addrspace(5) %"85", align 4
  %3 = load i32, ptr addrspace(5) %"85", align 4
  %4 = icmp uge i32 %3, 32
  store i1 %4, ptr addrspace(5) %"86", align 1
  %5 = load i1, ptr addrspace(5) %"86", align 1
  %"94" = call i1 @__zluda_ptx_impl_vote_sync_any_pred_negate(i1 %5, i32 -1)
  store i1 %"94", ptr addrspace(5) %"87", align 1
  %6 = load i1, ptr addrspace(5) %"87", align 1
  %"96" = select i1 %6, i32 1, i32 0
  store i32 %"96", ptr addrspace(5) %"88", align 4
  %7 = load i32, ptr addrspace(5) %"85", align 4
  %8 = zext i32 %7 to i64
  %"99" = mul i64 %8, 4
  store i64 %"99", ptr addrspace(5) %"98", align 8
  %9 = load i64, ptr addrspace(5) %"89", align 8
  %10 = load i64, ptr addrspace(5) %"98", align 8
  %"101" = add i64 %9, %10
  store i64 %"101", ptr addrspace(5) %"89", align 8
  %11 = load i64, ptr addrspace(5) %"89", align 8
  %12 = load i32, ptr addrspace(5) %"88", align 4
  %"106" = inttoptr i64 %11 to ptr
  store i32 %12, ptr %"106", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
