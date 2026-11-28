; Function Attrs: denormal_fpenv(dynamic)
declare hidden void @__zluda_ptx_impl___assertfail(i64, i64, i32, i64, i64) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @assertfail(ptr addrspace(4) byref(i64) %"130", ptr addrspace(4) byref(i64) %"131") #1 {
  %"132" = alloca i64, align 8, addrspace(5)
  %"133" = alloca i64, align 8, addrspace(5)
  %"134" = alloca i64, align 8, addrspace(5)
  %"135" = alloca i64, align 8, addrspace(5)
  %"138" = alloca i32, align 4, addrspace(5)
  %"140" = alloca i64, align 8, addrspace(5)
  %"143" = alloca i64, align 8, addrspace(5)
  %"146" = alloca i32, align 4, addrspace(5)
  %"149" = alloca i64, align 8, addrspace(5)
  %"152" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"128"

"128":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"130", align 8
  store i64 %2, ptr addrspace(5) %"132", align 8
  %3 = load i64, ptr addrspace(4) %"131", align 8
  store i64 %3, ptr addrspace(5) %"133", align 8
  store i32 0, ptr addrspace(5) %"138", align 4
  %"141" = getelementptr inbounds i8, ptr addrspace(5) %"140", i64 0
  %4 = load i64, ptr addrspace(5) %"132", align 8
  store i64 %4, ptr addrspace(5) %"141", align 8
  %"144" = getelementptr inbounds i8, ptr addrspace(5) %"143", i64 0
  %5 = load i64, ptr addrspace(5) %"132", align 8
  store i64 %5, ptr addrspace(5) %"144", align 8
  %"147" = getelementptr inbounds i8, ptr addrspace(5) %"146", i64 0
  %6 = load i32, ptr addrspace(5) %"138", align 4
  store i32 %6, ptr addrspace(5) %"147", align 4
  %"150" = getelementptr inbounds i8, ptr addrspace(5) %"149", i64 0
  %7 = load i64, ptr addrspace(5) %"132", align 8
  store i64 %7, ptr addrspace(5) %"150", align 8
  %"153" = getelementptr inbounds i8, ptr addrspace(5) %"152", i64 0
  %8 = load i64, ptr addrspace(5) %"132", align 8
  store i64 %8, ptr addrspace(5) %"153", align 8
  %9 = load i64, ptr addrspace(5) %"140", align 8
  %10 = load i64, ptr addrspace(5) %"143", align 8
  %11 = load i32, ptr addrspace(5) %"146", align 4
  %12 = load i64, ptr addrspace(5) %"149", align 8
  %13 = load i64, ptr addrspace(5) %"152", align 8
  call void @__zluda_ptx_impl___assertfail(i64 %9, i64 %10, i32 %11, i64 %12, i64 %13)
  br label %"129"

"129":                                            ; preds = %"128"
  %14 = load i64, ptr addrspace(5) %"132", align 8
  %"166" = inttoptr i64 %14 to ptr
  %15 = load i64, ptr %"166", align 8
  store i64 %15, ptr addrspace(5) %"134", align 8
  %16 = load i64, ptr addrspace(5) %"134", align 8
  %"157" = add i64 %16, 1
  store i64 %"157", ptr addrspace(5) %"135", align 8
  %17 = load i64, ptr addrspace(5) %"133", align 8
  %18 = load i64, ptr addrspace(5) %"135", align 8
  %"167" = inttoptr i64 %17 to ptr
  store i64 %18, ptr %"167", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
