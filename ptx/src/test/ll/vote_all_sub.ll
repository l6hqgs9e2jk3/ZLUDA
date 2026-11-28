; Function Attrs: denormal_fpenv(dynamic)
declare hidden i1 @__zluda_ptx_impl_vote_sync_all_pred(i1, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_laneid() #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vote_all_sub(ptr addrspace(4) byref(i64) %"92") #1 {
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  %"95" = alloca i1, align 1, addrspace(5)
  %"96" = alloca i1, align 1, addrspace(5)
  %"97" = alloca i32, align 4, addrspace(5)
  %"98" = alloca i64, align 8, addrspace(5)
  %"109" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"89"

"89":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"92", align 8
  store i64 %2, ptr addrspace(5) %"98", align 8
  %"79" = call i32 @__zluda_ptx_impl_sreg_laneid()
  store i32 %"79", ptr addrspace(5) %"93", align 4
  %"81" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"81", ptr addrspace(5) %"94", align 4
  %3 = load i32, ptr addrspace(5) %"93", align 4
  %4 = icmp eq i32 %3, 0
  store i1 %4, ptr addrspace(5) %"95", align 1
  store i1 false, ptr addrspace(5) %"96", align 1
  %5 = load i1, ptr addrspace(5) %"95", align 1
  br i1 %5, label %"44", label %"53"

"53":                                             ; preds = %"89"
  %"106" = call i1 @__zluda_ptx_impl_vote_sync_all_pred(i1 true, i32 -1)
  store i1 %"106", ptr addrspace(5) %"96", align 1
  br label %"44"

"44":                                             ; preds = %"53", %"89"
  %6 = load i1, ptr addrspace(5) %"96", align 1
  %"107" = select i1 %6, i32 1, i32 0
  store i32 %"107", ptr addrspace(5) %"97", align 4
  %7 = load i32, ptr addrspace(5) %"94", align 4
  %8 = zext i32 %7 to i64
  %"110" = mul i64 %8, 4
  store i64 %"110", ptr addrspace(5) %"109", align 8
  %9 = load i64, ptr addrspace(5) %"98", align 8
  %10 = load i64, ptr addrspace(5) %"109", align 8
  %"112" = add i64 %9, %10
  store i64 %"112", ptr addrspace(5) %"98", align 8
  %11 = load i64, ptr addrspace(5) %"98", align 8
  %12 = load i32, ptr addrspace(5) %"97", align 4
  %"117" = inttoptr i64 %11 to ptr
  store i32 %12, ptr %"117", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
