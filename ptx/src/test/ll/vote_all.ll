; Function Attrs: denormal_fpenv(dynamic)
declare hidden i1 @__zluda_ptx_impl_vote_sync_all_pred(i1, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_laneid() #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vote_all(ptr addrspace(4) byref(i64) %"90") #1 {
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i1, align 1, addrspace(5)
  %"94" = alloca i1, align 1, addrspace(5)
  %"95" = alloca i32, align 4, addrspace(5)
  %"96" = alloca i64, align 8, addrspace(5)
  %"108" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"87"

"87":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"90", align 8
  store i64 %2, ptr addrspace(5) %"96", align 8
  %"78" = call i32 @__zluda_ptx_impl_sreg_laneid()
  store i32 %"78", ptr addrspace(5) %"91", align 4
  %"80" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"80", ptr addrspace(5) %"92", align 4
  %3 = load i32, ptr addrspace(5) %"91", align 4
  %4 = icmp ne i32 %3, 0
  store i1 %4, ptr addrspace(5) %"93", align 1
  store i1 false, ptr addrspace(5) %"94", align 1
  %5 = load i1, ptr addrspace(5) %"93", align 1
  br i1 %5, label %"51", label %"52"

"51":                                             ; preds = %"87"
  %6 = load i1, ptr addrspace(5) %"93", align 1
  %"104" = call i1 @__zluda_ptx_impl_vote_sync_all_pred(i1 %6, i32 -2)
  store i1 %"104", ptr addrspace(5) %"94", align 1
  br label %"52"

"52":                                             ; preds = %"51", %"87"
  %7 = load i1, ptr addrspace(5) %"94", align 1
  %"106" = select i1 %7, i32 1, i32 0
  store i32 %"106", ptr addrspace(5) %"95", align 4
  %8 = load i32, ptr addrspace(5) %"92", align 4
  %9 = zext i32 %8 to i64
  %"109" = mul i64 %9, 4
  store i64 %"109", ptr addrspace(5) %"108", align 8
  %10 = load i64, ptr addrspace(5) %"96", align 8
  %11 = load i64, ptr addrspace(5) %"108", align 8
  %"111" = add i64 %10, %11
  store i64 %"111", ptr addrspace(5) %"96", align 8
  %12 = load i64, ptr addrspace(5) %"96", align 8
  %13 = load i32, ptr addrspace(5) %"95", align 4
  %"116" = inttoptr i64 %12 to ptr
  store i32 %13, ptr %"116", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
