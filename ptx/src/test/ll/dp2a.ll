; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_dp2a_hi_s32_s32(i32, i32, i32) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @dp2a(ptr addrspace(4) byref(i64) %"81", ptr addrspace(4) byref(i64) %"82") #1 {
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"80"

"80":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %2, ptr addrspace(5) %"83", align 8
  %3 = load i64, ptr addrspace(4) %"82", align 8
  store i64 %3, ptr addrspace(5) %"84", align 8
  %4 = load i64, ptr addrspace(5) %"83", align 8
  %"103" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"103", align 4
  store i32 %5, ptr addrspace(5) %"85", align 4
  %6 = load i64, ptr addrspace(5) %"83", align 8
  %"104" = inttoptr i64 %6 to ptr
  %"77" = getelementptr inbounds i8, ptr %"104", i64 4
  %7 = load i32, ptr %"77", align 4
  store i32 %7, ptr addrspace(5) %"86", align 4
  %8 = load i64, ptr addrspace(5) %"83", align 8
  %"105" = inttoptr i64 %8 to ptr
  %"79" = getelementptr inbounds i8, ptr %"105", i64 8
  %9 = load i32, ptr %"79", align 4
  store i32 %9, ptr addrspace(5) %"87", align 4
  %10 = load i32, ptr addrspace(5) %"85", align 4
  %11 = load i32, ptr addrspace(5) %"86", align 4
  %12 = load i32, ptr addrspace(5) %"87", align 4
  %"106" = call i32 @__zluda_ptx_impl_dp2a_hi_s32_s32(i32 %10, i32 %11, i32 %12)
  store i32 %"106", ptr addrspace(5) %"88", align 4
  %13 = load i64, ptr addrspace(5) %"84", align 8
  %14 = load i32, ptr addrspace(5) %"88", align 4
  %"110" = inttoptr i64 %13 to ptr
  store i32 %14, ptr %"110", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
