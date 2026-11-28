%struct.f64.f64.f64.i8 = type { double, double, double, i8 }

; Function Attrs: strictfp denormal_fpenv(dynamic)
declare hidden %struct.f64.f64.f64.i8 @__zluda_ptx_impl_div_f64_part1(double, double) #0

; Function Attrs: strictfp denormal_fpenv(dynamic)
declare hidden double @__zluda_ptx_impl_div_f64_part2(double, double, double, double, double, i8) #0

; Function Attrs: strictfp denormal_fpenv(float: preservesign)
define amdgpu_kernel void @rcp_f64(ptr addrspace(4) byref(i64) %"114", ptr addrspace(4) byref(i64) %"115") #1 {
  %"116" = alloca i64, align 8, addrspace(5)
  %"117" = alloca i64, align 8, addrspace(5)
  %"118" = alloca double, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"108"

"108":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"114", align 8
  store i64 %2, ptr addrspace(5) %"116", align 8
  %3 = load i64, ptr addrspace(4) %"115", align 8
  store i64 %3, ptr addrspace(5) %"117", align 8
  %4 = load i64, ptr addrspace(5) %"116", align 8
  %"128" = inttoptr i64 %4 to ptr
  %5 = load double, ptr %"128", align 8
  store double %5, ptr addrspace(5) %"118", align 8
  %6 = load double, ptr addrspace(5) %"118", align 8
  %7 = call %struct.f64.f64.f64.i8 @__zluda_ptx_impl_div_f64_part1(double 1.000000e+00, double %6)
  %"78" = extractvalue %struct.f64.f64.f64.i8 %7, 0
  %"79" = extractvalue %struct.f64.f64.f64.i8 %7, 1
  %"80" = extractvalue %struct.f64.f64.f64.i8 %7, 2
  %"81" = extractvalue %struct.f64.f64.f64.i8 %7, 3
  call void @llvm.amdgcn.s.setreg(i32 6145, i32 12)
  %8 = load double, ptr addrspace(5) %"118", align 8
  %"124" = call double @__zluda_ptx_impl_div_f64_part2(double 1.000000e+00, double %8, double %"78", double %"79", double %"80", i8 %"81")
  store double %"124", ptr addrspace(5) %"118", align 8
  %9 = load i64, ptr addrspace(5) %"117", align 8
  %10 = load double, ptr addrspace(5) %"118", align 8
  %"129" = inttoptr i64 %9 to ptr
  store double %10, ptr %"129", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.setreg(i32 immarg, i32) #2

attributes #0 = { strictfp denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { strictfp denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
