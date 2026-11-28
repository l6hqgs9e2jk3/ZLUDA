; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_vote_ballot_b32(i1) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vote_ballot_nosync(ptr addrspace(4) byref(i64) %"80") #1 {
  %"81" = alloca i32, align 4, addrspace(5)
  %"82" = alloca i1, align 1, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"78"

"78":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %2, ptr addrspace(5) %"84", align 8
  %"75" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"75", ptr addrspace(5) %"81", align 4
  %3 = load i32, ptr addrspace(5) %"81", align 4
  %4 = icmp uge i32 %3, 34
  store i1 %4, ptr addrspace(5) %"82", align 1
  %5 = load i1, ptr addrspace(5) %"82", align 1
  %"99" = call i32 @__zluda_ptx_impl_vote_ballot_b32(i1 %5)
  store i32 %"99", ptr addrspace(5) %"83", align 4
  %6 = load i32, ptr addrspace(5) %"81", align 4
  %7 = zext i32 %6 to i64
  %"92" = mul i64 %7, 4
  store i64 %"92", ptr addrspace(5) %"91", align 8
  %8 = load i64, ptr addrspace(5) %"84", align 8
  %9 = load i64, ptr addrspace(5) %"91", align 8
  %"94" = add i64 %8, %9
  store i64 %"94", ptr addrspace(5) %"84", align 8
  %10 = load i64, ptr addrspace(5) %"84", align 8
  %11 = load i32, ptr addrspace(5) %"83", align 4
  %"100" = inttoptr i64 %10 to ptr
  store i32 %11, ptr %"100", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
