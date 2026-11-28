; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @cvt_u64_f16(ptr addrspace(4) byref(i64) %"87", ptr addrspace(4) byref(i64) %"88") #0 {
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca half, align 2, addrspace(5)
  %"92" = alloca half, align 2, addrspace(5)
  %"93" = alloca half, align 2, addrspace(5)
  %"94" = alloca i64, align 8, addrspace(5)
  %"95" = alloca i64, align 8, addrspace(5)
  %"96" = alloca i64, align 8, addrspace(5)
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
  %5 = load i16, ptr %"118", align 2
  %"99" = bitcast i16 %5 to half
  store half %"99", ptr addrspace(5) %"91", align 2
  %6 = load i64, ptr addrspace(5) %"89", align 8
  %"119" = inttoptr i64 %6 to ptr
  %"79" = getelementptr inbounds i8, ptr %"119", i64 2
  %7 = load i16, ptr %"79", align 2
  %"102" = bitcast i16 %7 to half
  store half %"102", ptr addrspace(5) %"92", align 2
  %8 = load i64, ptr addrspace(5) %"89", align 8
  %"121" = inttoptr i64 %8 to ptr
  %"81" = getelementptr inbounds i8, ptr %"121", i64 4
  %9 = load i16, ptr %"81", align 2
  %"104" = bitcast i16 %9 to half
  store half %"104", ptr addrspace(5) %"93", align 2
  %10 = load half, ptr addrspace(5) %"91", align 2
  %11 = call i64 @llvm.fptoui.sat.i64.f16(half %10)
  %12 = call i1 @llvm.is.fpclass.f16(half %10, /* (nan) */ i32 3)
  %13 = select i1 %12, i64 -9223372036854775808, i64 %11
  store i64 %13, ptr addrspace(5) %"94", align 8
  %14 = load half, ptr addrspace(5) %"92", align 2
  %15 = call i64 @llvm.fptoui.sat.i64.f16(half %14)
  %16 = call i1 @llvm.is.fpclass.f16(half %14, /* (nan) */ i32 3)
  %17 = select i1 %16, i64 -9223372036854775808, i64 %15
  store i64 %17, ptr addrspace(5) %"95", align 8
  %18 = load half, ptr addrspace(5) %"93", align 2
  %19 = call i64 @llvm.fptoui.sat.i64.f16(half %18)
  %20 = call i1 @llvm.is.fpclass.f16(half %18, /* (nan) */ i32 3)
  %21 = select i1 %20, i64 -9223372036854775808, i64 %19
  store i64 %21, ptr addrspace(5) %"96", align 8
  %22 = load i64, ptr addrspace(5) %"90", align 8
  %23 = load i64, ptr addrspace(5) %"94", align 8
  %"123" = inttoptr i64 %22 to ptr
  store i64 %23, ptr %"123", align 8
  %24 = load i64, ptr addrspace(5) %"90", align 8
  %"124" = inttoptr i64 %24 to ptr
  %"83" = getelementptr inbounds i8, ptr %"124", i64 8
  %25 = load i64, ptr addrspace(5) %"95", align 8
  store i64 %25, ptr %"83", align 8
  %26 = load i64, ptr addrspace(5) %"90", align 8
  %"125" = inttoptr i64 %26 to ptr
  %"85" = getelementptr inbounds i8, ptr %"125", i64 16
  %27 = load i64, ptr addrspace(5) %"96", align 8
  store i64 %27, ptr %"85", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptoui.sat.i64.f16(half) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @llvm.is.fpclass.f16(half, i32 immarg) #2

attributes #0 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
