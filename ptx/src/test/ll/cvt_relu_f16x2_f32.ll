; Function Attrs: denormal_fpenv(ieee)
define amdgpu_kernel void @cvt_relu_f16x2_f32(ptr addrspace(4) byref(i64) %"87", ptr addrspace(4) byref(i64) %"88") #0 {
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  %"95" = alloca <2 x half>, align 4, addrspace(5)
  %"96" = alloca <2 x half>, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"86"

"86":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"87", align 8
  store i64 %2, ptr addrspace(5) %"89", align 8
  %3 = load i64, ptr addrspace(4) %"88", align 8
  store i64 %3, ptr addrspace(5) %"90", align 8
  %4 = load i64, ptr addrspace(5) %"89", align 8
  %"118" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"118", align 4
  %"99" = bitcast float %5 to i32
  store i32 %"99", ptr addrspace(5) %"91", align 4
  %6 = load i64, ptr addrspace(5) %"89", align 8
  %"119" = inttoptr i64 %6 to ptr
  %"79" = getelementptr inbounds i8, ptr %"119", i64 4
  %7 = load float, ptr %"79", align 4
  %"102" = bitcast float %7 to i32
  store i32 %"102", ptr addrspace(5) %"92", align 4
  %8 = load i64, ptr addrspace(5) %"89", align 8
  %"121" = inttoptr i64 %8 to ptr
  %"81" = getelementptr inbounds i8, ptr %"121", i64 8
  %9 = load float, ptr %"81", align 4
  %"104" = bitcast float %9 to i32
  store i32 %"104", ptr addrspace(5) %"93", align 4
  %10 = load i64, ptr addrspace(5) %"89", align 8
  %"123" = inttoptr i64 %10 to ptr
  %"83" = getelementptr inbounds i8, ptr %"123", i64 12
  %11 = load float, ptr %"83", align 4
  %"106" = bitcast float %11 to i32
  store i32 %"106", ptr addrspace(5) %"94", align 4
  %12 = load i32, ptr addrspace(5) %"91", align 4
  %13 = load i32, ptr addrspace(5) %"92", align 4
  %"125" = bitcast i32 %12 to float
  %"126" = bitcast i32 %13 to float
  %14 = fptrunc float %"125" to half
  %15 = fptrunc float %"126" to half
  %16 = call half @llvm.maximum.f16(half %14, half 0.000000e+00)
  %17 = call half @llvm.maximum.f16(half %15, half 0.000000e+00)
  %18 = insertelement <2 x half> poison, half %16, i32 1
  %"107" = insertelement <2 x half> %18, half %17, i32 0
  store <2 x half> %"107", ptr addrspace(5) %"95", align 4
  %19 = load i32, ptr addrspace(5) %"93", align 4
  %20 = load i32, ptr addrspace(5) %"94", align 4
  %"127" = bitcast i32 %19 to float
  %"128" = bitcast i32 %20 to float
  %21 = fptrunc float %"127" to half
  %22 = fptrunc float %"128" to half
  %23 = call half @llvm.maximum.f16(half %21, half 0.000000e+00)
  %24 = call half @llvm.maximum.f16(half %22, half 0.000000e+00)
  %25 = insertelement <2 x half> poison, half %23, i32 1
  %"110" = insertelement <2 x half> %25, half %24, i32 0
  store <2 x half> %"110", ptr addrspace(5) %"96", align 4
  %26 = load i64, ptr addrspace(5) %"90", align 8
  %27 = load <2 x half>, ptr addrspace(5) %"95", align 4
  %"129" = inttoptr i64 %26 to ptr addrspace(1)
  %"130" = bitcast <2 x half> %27 to i32
  store i32 %"130", ptr addrspace(1) %"129", align 4
  %28 = load i64, ptr addrspace(5) %"90", align 8
  %"131" = inttoptr i64 %28 to ptr addrspace(1)
  %"85" = getelementptr inbounds i8, ptr addrspace(1) %"131", i64 4
  %29 = load <2 x half>, ptr addrspace(5) %"96", align 4
  %"132" = bitcast <2 x half> %29 to i32
  store i32 %"132", ptr addrspace(1) %"85", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.maximum.f16(half, half) #2

attributes #0 = { denormal_fpenv(ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
