; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mad_extended(ptr addrspace(4) byref(i64) %"99", ptr addrspace(4) byref(i64) %"100") #0 {
  %"101" = alloca i64, align 8, addrspace(5)
  %"102" = alloca i64, align 8, addrspace(5)
  %"103" = alloca i32, align 4, addrspace(5)
  %"104" = alloca i32, align 4, addrspace(5)
  %"105" = alloca i32, align 4, addrspace(5)
  %"106" = alloca i32, align 4, addrspace(5)
  %"107" = alloca i32, align 4, addrspace(5)
  %"108" = alloca i32, align 4, addrspace(5)
  %"109" = alloca i32, align 4, addrspace(5)
  %"110" = alloca i32, align 4, addrspace(5)
  %"111" = alloca i32, align 4, addrspace(5)
  %"112" = alloca i32, align 4, addrspace(5)
  %__ZLUDA_REG_CC_CF = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"98"

"98":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"99", align 8
  store i64 %2, ptr addrspace(5) %"101", align 8
  %3 = load i64, ptr addrspace(4) %"100", align 8
  store i64 %3, ptr addrspace(5) %"102", align 8
  %4 = load i64, ptr addrspace(5) %"101", align 8
  %"151" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"151", align 4
  store i32 %5, ptr addrspace(5) %"103", align 4
  %6 = load i64, ptr addrspace(5) %"101", align 8
  %"152" = inttoptr i64 %6 to ptr
  %"83" = getelementptr inbounds i8, ptr %"152", i64 4
  %7 = load i32, ptr %"83", align 4
  store i32 %7, ptr addrspace(5) %"104", align 4
  %8 = load i64, ptr addrspace(5) %"101", align 8
  %"153" = inttoptr i64 %8 to ptr
  %"85" = getelementptr inbounds i8, ptr %"153", i64 8
  %9 = load i32, ptr %"85", align 4
  store i32 %9, ptr addrspace(5) %"105", align 4
  %10 = load i64, ptr addrspace(5) %"101", align 8
  %"154" = inttoptr i64 %10 to ptr
  %"87" = getelementptr inbounds i8, ptr %"154", i64 12
  %11 = load i32, ptr %"87", align 4
  store i32 %11, ptr addrspace(5) %"106", align 4
  %12 = load i64, ptr addrspace(5) %"101", align 8
  %"155" = inttoptr i64 %12 to ptr
  %"89" = getelementptr inbounds i8, ptr %"155", i64 16
  %13 = load i32, ptr %"89", align 4
  store i32 %13, ptr addrspace(5) %"107", align 4
  %14 = load i64, ptr addrspace(5) %"101", align 8
  %"156" = inttoptr i64 %14 to ptr
  %"91" = getelementptr inbounds i8, ptr %"156", i64 20
  %15 = load i32, ptr %"91", align 4
  store i32 %15, ptr addrspace(5) %"108", align 4
  %16 = load i32, ptr addrspace(5) %"103", align 4
  %17 = load i32, ptr addrspace(5) %"104", align 4
  %18 = load i32, ptr addrspace(5) %"105", align 4
  %19 = mul i32 %16, %17
  %20 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %19, i32 %18)
  %21 = extractvalue { i32, i1 } %20, 0
  %22 = extractvalue { i32, i1 } %20, 1
  store i1 %22, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %21, ptr addrspace(5) %"109", align 4
  %23 = load i32, ptr addrspace(5) %"103", align 4
  %24 = load i32, ptr addrspace(5) %"104", align 4
  %25 = load i32, ptr addrspace(5) %"106", align 4
  %26 = mul i32 %23, %24
  %27 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %28 = zext i1 %27 to i32
  %29 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %26, i32 %25)
  %30 = extractvalue { i32, i1 } %29, 0
  %31 = extractvalue { i32, i1 } %29, 1
  %32 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %30, i32 %28)
  %33 = extractvalue { i32, i1 } %32, 0
  %34 = extractvalue { i32, i1 } %32, 1
  %35 = or i1 %31, %34
  store i1 %35, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %33, ptr addrspace(5) %"110", align 4
  %36 = load i32, ptr addrspace(5) %"103", align 4
  %37 = load i32, ptr addrspace(5) %"104", align 4
  %38 = load i32, ptr addrspace(5) %"107", align 4
  %39 = mul i32 %36, %37
  %40 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %41 = zext i1 %40 to i32
  %42 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %39, i32 %38)
  %43 = extractvalue { i32, i1 } %42, 0
  %44 = extractvalue { i32, i1 } %42, 1
  %45 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %43, i32 %41)
  %46 = extractvalue { i32, i1 } %45, 0
  %47 = extractvalue { i32, i1 } %45, 1
  %48 = or i1 %44, %47
  store i1 %48, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  store i32 %46, ptr addrspace(5) %"111", align 4
  %49 = load i32, ptr addrspace(5) %"103", align 4
  %50 = load i32, ptr addrspace(5) %"104", align 4
  %51 = load i32, ptr addrspace(5) %"108", align 4
  %52 = mul i32 %49, %50
  %53 = add i32 %52, %51
  %54 = load i1, ptr addrspace(5) %__ZLUDA_REG_CC_CF, align 1
  %55 = zext i1 %54 to i32
  %56 = add i32 %53, %55
  store i32 %56, ptr addrspace(5) %"112", align 4
  %57 = load i64, ptr addrspace(5) %"102", align 8
  %58 = load i32, ptr addrspace(5) %"109", align 4
  %"157" = inttoptr i64 %57 to ptr
  store i32 %58, ptr %"157", align 4
  %59 = load i64, ptr addrspace(5) %"102", align 8
  %"158" = inttoptr i64 %59 to ptr
  %"93" = getelementptr inbounds i8, ptr %"158", i64 4
  %60 = load i32, ptr addrspace(5) %"110", align 4
  store i32 %60, ptr %"93", align 4
  %61 = load i64, ptr addrspace(5) %"102", align 8
  %"159" = inttoptr i64 %61 to ptr
  %"95" = getelementptr inbounds i8, ptr %"159", i64 8
  %62 = load i32, ptr addrspace(5) %"111", align 4
  store i32 %62, ptr %"95", align 4
  %63 = load i64, ptr addrspace(5) %"102", align 8
  %"160" = inttoptr i64 %63 to ptr
  %"97" = getelementptr inbounds i8, ptr %"160", i64 12
  %64 = load i32, ptr addrspace(5) %"112", align 4
  store i32 %64, ptr %"97", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
