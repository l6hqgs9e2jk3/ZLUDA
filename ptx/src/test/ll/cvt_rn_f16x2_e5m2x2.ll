; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_cvt_rn_f16x2_e5m2x2(i16) #0

; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @cvt_rn_f16x2_e5m2x2(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #1 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i16, align 2, addrspace(5)
  %"80" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"74"

"74":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"75", align 8
  store i64 %2, ptr addrspace(5) %"77", align 8
  %3 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %3, ptr addrspace(5) %"78", align 8
  %4 = load i64, ptr addrspace(5) %"77", align 8
  %"89" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"89", align 2
  store i16 %5, ptr addrspace(5) %"79", align 2
  %6 = load i16, ptr addrspace(5) %"79", align 2
  %"93" = call i32 @__zluda_ptx_impl_cvt_rn_f16x2_e5m2x2(i16 %6)
  %"90" = bitcast i32 %"93" to <2 x half>
  %"85" = bitcast <2 x half> %"90" to i32
  store i32 %"85", ptr addrspace(5) %"80", align 4
  %7 = load i64, ptr addrspace(5) %"78", align 8
  %8 = load i32, ptr addrspace(5) %"80", align 4
  %"92" = inttoptr i64 %7 to ptr
  store i32 %8, ptr %"92", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
