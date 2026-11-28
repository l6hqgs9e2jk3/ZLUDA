; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_bfi_b32(i32, i32, i32, i32) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @bfi(ptr addrspace(4) byref(i64) %"83", ptr addrspace(4) byref(i64) %"84") #1 {
  %"85" = alloca i64, align 8, addrspace(5)
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"82"

"82":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"83", align 8
  store i64 %2, ptr addrspace(5) %"85", align 8
  %3 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %3, ptr addrspace(5) %"86", align 8
  %4 = load i64, ptr addrspace(5) %"85", align 8
  %"108" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"108", align 4
  store i32 %5, ptr addrspace(5) %"87", align 4
  %6 = load i64, ptr addrspace(5) %"85", align 8
  %"109" = inttoptr i64 %6 to ptr
  %"77" = getelementptr inbounds i8, ptr %"109", i64 4
  %7 = load i32, ptr %"77", align 4
  store i32 %7, ptr addrspace(5) %"88", align 4
  %8 = load i64, ptr addrspace(5) %"85", align 8
  %"110" = inttoptr i64 %8 to ptr
  %"79" = getelementptr inbounds i8, ptr %"110", i64 8
  %9 = load i32, ptr %"79", align 4
  store i32 %9, ptr addrspace(5) %"89", align 4
  %10 = load i64, ptr addrspace(5) %"85", align 8
  %"111" = inttoptr i64 %10 to ptr
  %"81" = getelementptr inbounds i8, ptr %"111", i64 12
  %11 = load i32, ptr %"81", align 4
  store i32 %11, ptr addrspace(5) %"90", align 4
  %12 = load i32, ptr addrspace(5) %"87", align 4
  %13 = load i32, ptr addrspace(5) %"88", align 4
  %14 = load i32, ptr addrspace(5) %"89", align 4
  %15 = load i32, ptr addrspace(5) %"90", align 4
  %"112" = call i32 @__zluda_ptx_impl_bfi_b32(i32 %12, i32 %13, i32 %14, i32 %15)
  store i32 %"112", ptr addrspace(5) %"87", align 4
  %16 = load i64, ptr addrspace(5) %"86", align 8
  %17 = load i32, ptr addrspace(5) %"87", align 4
  %"115" = inttoptr i64 %16 to ptr
  store i32 %17, ptr %"115", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
