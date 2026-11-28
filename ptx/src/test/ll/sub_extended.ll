; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @sub_extended(ptr addrspace(4) byref(i64) %"105", ptr addrspace(4) byref(i64) %"106") #0 {
  %"107" = alloca i64, align 8, addrspace(5)
  %"108" = alloca i64, align 8, addrspace(5)
  %"109" = alloca i32, align 4, addrspace(5)
  %"110" = alloca i32, align 4, addrspace(5)
  %"111" = alloca i32, align 4, addrspace(5)
  %"112" = alloca i32, align 4, addrspace(5)
  %"113" = alloca i32, align 4, addrspace(5)
  %"114" = alloca i32, align 4, addrspace(5)
  %"115" = alloca i32, align 4, addrspace(5)
  %"116" = alloca i32, align 4, addrspace(5)
  %"117" = alloca i32, align 4, addrspace(5)
  %"118" = alloca i32, align 4, addrspace(5)
  %"119" = alloca i32, align 4, addrspace(5)
  %"120" = alloca i32, align 4, addrspace(5)
  %__ZLUDA_REG_CC_CF = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"104"

"104":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"105", align 8
  store i64 %2, ptr addrspace(5) %"107", align 8
  %3 = load i64, ptr addrspace(4) %"106", align 8
  store i64 %3, ptr addrspace(5) %"108", align 8
  %4 = load i64, ptr addrspace(5) %"107", align 8
  %"159" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"159", align 4
  store i32 %5, ptr addrspace(5) %"109", align 4
  %6 = load i64, ptr addrspace(5) %"107", align 8
  %"160" = inttoptr i64 %6 to ptr
  %"85" = getelementptr inbounds i8, ptr %"160", i64 4
  %7 = load i32, ptr %"85", align 4
  store i32 %7, ptr addrspace(5) %"110", align 4
  %8 = load i64, ptr addrspace(5) %"107", align 8
  %"161" = inttoptr i64 %8 to ptr
  %"87" = getelementptr inbounds i8, ptr %"161", i64 8
  %9 = load i32, ptr %"87", align 4
  store i32 %9, ptr addrspace(5) %"111", align 4
  %10 = load i64, ptr addrspace(5) %"107", align 8
  %"162" = inttoptr i64 %10 to ptr
  %"89" = getelementptr inbounds i8, ptr %"162", i64 12
  %11 = load i32, ptr %"89", align 4
  store i32 %11, ptr addrspace(5) %"112", align 4
  %12 = load i64, ptr addrspace(5) %"107", align 8
  %"163" = inttoptr i64 %12 to ptr
  %"91" = getelementptr inbounds i8, ptr %"163", i64 16
  %13 = load i32, ptr %"91", align 4
  store i32 %13, ptr addrspace(5) %"113", align 4
  %14 = load i64, ptr addrspace(5) %"107", align 8
  %"164" = inttoptr i64 %14 to ptr
  %"93" = getelementptr inbounds i8, ptr %"164", i64 20
  %15 = load i32, ptr %"93", align 4
  store i32 %15, ptr addrspace(5) %"114", align 4
  %16 = load i64, ptr addrspace(5) %"107", align 8
  %"165" = inttoptr i64 %16 to ptr
  %"95" = getelementptr inbounds i8, ptr %"165", i64 24
  %17 = load i32, ptr %"95", align 4
  store i32 %17, ptr addrspace(5) %"115", align 4
  %18 = load i64, ptr addrspace(5) %"107", align 8
  %"166" = inttoptr i64 %18 to ptr
  %"97" = getelementptr inbounds i8, ptr %"166", i64 28
  %19 = load i32, ptr %"97", align 4
  store i32 %19, ptr addrspace(5) %"116", align 4
  %20 = load i32, ptr addrspace(5) %"109", align 4
  %21 = load i32, ptr addrspace(5) %"113", align 4
  %22 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %20, i32 %21)
  %23 = extractvalue { i32, i1 } %22, 0
  %24 = extractvalue { i32, i1 } %22, 1
  %25 = xor i1 %24, true
  store i1 %25, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %23, ptr addrspace(5) %"117", align 4
  %26 = load i32, ptr addrspace(5) %"110", align 4
  %27 = load i32, ptr addrspace(5) %"114", align 4
  %28 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %29 = xor i1 %28, true
  %30 = zext i1 %29 to i32
  %31 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %26, i32 %27)
  %32 = extractvalue { i32, i1 } %31, 0
  %33 = extractvalue { i32, i1 } %31, 1
  %34 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %32, i32 %30)
  %35 = extractvalue { i32, i1 } %34, 0
  %36 = extractvalue { i32, i1 } %34, 1
  %37 = or i1 %33, %36
  %38 = xor i1 %37, true
  store i1 %38, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %35, ptr addrspace(5) %"118", align 4
  %39 = load i32, ptr addrspace(5) %"111", align 4
  %40 = load i32, ptr addrspace(5) %"115", align 4
  %41 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %42 = xor i1 %41, true
  %43 = zext i1 %42 to i32
  %44 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %39, i32 %40)
  %45 = extractvalue { i32, i1 } %44, 0
  %46 = extractvalue { i32, i1 } %44, 1
  %47 = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %45, i32 %43)
  %48 = extractvalue { i32, i1 } %47, 0
  %49 = extractvalue { i32, i1 } %47, 1
  %50 = or i1 %46, %49
  %51 = xor i1 %50, true
  store i1 %51, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %48, ptr addrspace(5) %"119", align 4
  %52 = load i32, ptr addrspace(5) %"112", align 4
  %53 = load i32, ptr addrspace(5) %"116", align 4
  %54 = sub i32 %52, %53
  %55 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %56 = xor i1 %55, true
  %57 = zext i1 %56 to i32
  %58 = sub i32 %54, %57
  store i32 %58, ptr addrspace(5) %"120", align 4
  %59 = load i64, ptr addrspace(5) %"108", align 8
  %60 = load i32, ptr addrspace(5) %"117", align 4
  %"167" = inttoptr i64 %59 to ptr
  store i32 %60, ptr %"167", align 4
  %61 = load i64, ptr addrspace(5) %"108", align 8
  %"168" = inttoptr i64 %61 to ptr
  %"99" = getelementptr inbounds i8, ptr %"168", i64 4
  %62 = load i32, ptr addrspace(5) %"118", align 4
  store i32 %62, ptr %"99", align 4
  %63 = load i64, ptr addrspace(5) %"108", align 8
  %"169" = inttoptr i64 %63 to ptr
  %"101" = getelementptr inbounds i8, ptr %"169", i64 8
  %64 = load i32, ptr addrspace(5) %"119", align 4
  store i32 %64, ptr %"101", align 4
  %65 = load i64, ptr addrspace(5) %"108", align 8
  %"170" = inttoptr i64 %65 to ptr
  %"103" = getelementptr inbounds i8, ptr %"170", i64 12
  %66 = load i32, ptr addrspace(5) %"120", align 4
  store i32 %66, ptr %"103", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.usub.with.overflow.i32(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
