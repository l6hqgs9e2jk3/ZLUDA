; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @cvt_rni_u16_f32(ptr addrspace(4) byref(i64) %"75", ptr addrspace(4) byref(i64) %"76") #0 {
  %"77" = alloca i64, align 8, addrspace(5)
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca float, align 4, addrspace(5)
  %"80" = alloca i16, align 2, addrspace(5)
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
  %"89" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load float, ptr addrspace(1) %"89", align 4
  store float %5, ptr addrspace(5) %"79", align 4
  %6 = load float, ptr addrspace(5) %"79", align 4
  %7 = call float @llvm.roundeven.f32(float %6)
  %8 = call i16 @llvm.fptoui.sat.i16.f32(float %7)
  store i16 %8, ptr addrspace(5) %"80", align 2
  %9 = load i64, ptr addrspace(5) %"78", align 8
  %10 = load i16, ptr addrspace(5) %"80", align 2
  %"90" = inttoptr i64 %9 to ptr
  store i16 %10, ptr %"90", align 2
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.roundeven.f32(float) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptoui.sat.i16.f32(float) #2

attributes #0 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
