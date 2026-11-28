; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector8_extract(ptr addrspace(4) byref(i64) %"85", ptr addrspace(4) byref(i64) %"86") #0 {
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i16, align 2, addrspace(5)
  %"90" = alloca i16, align 2, addrspace(5)
  %"91" = alloca i16, align 2, addrspace(5)
  %"92" = alloca i16, align 2, addrspace(5)
  %"93" = alloca i16, align 2, addrspace(5)
  %"94" = alloca i16, align 2, addrspace(5)
  %"95" = alloca i16, align 2, addrspace(5)
  %"96" = alloca i16, align 2, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"84"

"84":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"85", align 8
  store i64 %2, ptr addrspace(5) %"87", align 8
  %3 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %3, ptr addrspace(5) %"88", align 8
  %4 = load i64, ptr addrspace(5) %"87", align 8
  %"133" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load <8 x i8>, ptr addrspace(1) %"133", align 8
  %"134" = extractelement <8 x i8> %5, i8 0
  %"135" = extractelement <8 x i8> %5, i8 1
  %"136" = extractelement <8 x i8> %5, i8 2
  %"137" = extractelement <8 x i8> %5, i8 3
  %"138" = extractelement <8 x i8> %5, i8 4
  %"139" = extractelement <8 x i8> %5, i8 5
  %"140" = extractelement <8 x i8> %5, i8 6
  %"141" = extractelement <8 x i8> %5, i8 7
  %"100" = zext i8 %"134" to i16
  %"101" = zext i8 %"135" to i16
  %"102" = zext i8 %"136" to i16
  %"103" = zext i8 %"137" to i16
  %"104" = zext i8 %"138" to i16
  %"105" = zext i8 %"139" to i16
  %"106" = zext i8 %"140" to i16
  %"107" = zext i8 %"141" to i16
  store i16 %"100", ptr addrspace(5) %"89", align 2
  store i16 %"101", ptr addrspace(5) %"90", align 2
  store i16 %"102", ptr addrspace(5) %"91", align 2
  store i16 %"103", ptr addrspace(5) %"92", align 2
  store i16 %"104", ptr addrspace(5) %"93", align 2
  store i16 %"105", ptr addrspace(5) %"94", align 2
  store i16 %"106", ptr addrspace(5) %"95", align 2
  store i16 %"107", ptr addrspace(5) %"96", align 2
  %6 = load i16, ptr addrspace(5) %"92", align 2
  %7 = load i16, ptr addrspace(5) %"93", align 2
  %8 = load i16, ptr addrspace(5) %"94", align 2
  %9 = load i16, ptr addrspace(5) %"95", align 2
  %10 = load i16, ptr addrspace(5) %"96", align 2
  %11 = load i16, ptr addrspace(5) %"89", align 2
  %12 = load i16, ptr addrspace(5) %"90", align 2
  %13 = load i16, ptr addrspace(5) %"91", align 2
  %14 = insertelement <8 x i16> undef, i16 %6, i8 0
  %15 = insertelement <8 x i16> %14, i16 %7, i8 1
  %16 = insertelement <8 x i16> %15, i16 %8, i8 2
  %17 = insertelement <8 x i16> %16, i16 %9, i8 3
  %18 = insertelement <8 x i16> %17, i16 %10, i8 4
  %19 = insertelement <8 x i16> %18, i16 %11, i8 5
  %20 = insertelement <8 x i16> %19, i16 %12, i8 6
  %"82" = insertelement <8 x i16> %20, i16 %13, i8 7
  %"116" = extractelement <8 x i16> %"82", i8 0
  %"117" = extractelement <8 x i16> %"82", i8 1
  %"118" = extractelement <8 x i16> %"82", i8 2
  %"119" = extractelement <8 x i16> %"82", i8 3
  %"120" = extractelement <8 x i16> %"82", i8 4
  %"121" = extractelement <8 x i16> %"82", i8 5
  %"122" = extractelement <8 x i16> %"82", i8 6
  %"123" = extractelement <8 x i16> %"82", i8 7
  store i16 %"116", ptr addrspace(5) %"93", align 2
  store i16 %"117", ptr addrspace(5) %"94", align 2
  store i16 %"118", ptr addrspace(5) %"95", align 2
  store i16 %"119", ptr addrspace(5) %"96", align 2
  store i16 %"120", ptr addrspace(5) %"89", align 2
  store i16 %"121", ptr addrspace(5) %"90", align 2
  store i16 %"122", ptr addrspace(5) %"91", align 2
  store i16 %"123", ptr addrspace(5) %"92", align 2
  %21 = load i16, ptr addrspace(5) %"89", align 2
  %22 = load i16, ptr addrspace(5) %"90", align 2
  %23 = load i16, ptr addrspace(5) %"91", align 2
  %24 = load i16, ptr addrspace(5) %"92", align 2
  %25 = load i16, ptr addrspace(5) %"93", align 2
  %26 = load i16, ptr addrspace(5) %"94", align 2
  %27 = load i16, ptr addrspace(5) %"95", align 2
  %28 = load i16, ptr addrspace(5) %"96", align 2
  %"142" = trunc i16 %21 to i8
  %"143" = trunc i16 %22 to i8
  %"144" = trunc i16 %23 to i8
  %"145" = trunc i16 %24 to i8
  %"146" = trunc i16 %25 to i8
  %"147" = trunc i16 %26 to i8
  %"148" = trunc i16 %27 to i8
  %"149" = trunc i16 %28 to i8
  %29 = insertelement <8 x i8> undef, i8 %"142", i8 0
  %30 = insertelement <8 x i8> %29, i8 %"143", i8 1
  %31 = insertelement <8 x i8> %30, i8 %"144", i8 2
  %32 = insertelement <8 x i8> %31, i8 %"145", i8 3
  %33 = insertelement <8 x i8> %32, i8 %"146", i8 4
  %34 = insertelement <8 x i8> %33, i8 %"147", i8 5
  %35 = insertelement <8 x i8> %34, i8 %"148", i8 6
  %"83" = insertelement <8 x i8> %35, i8 %"149", i8 7
  %36 = load i64, ptr addrspace(5) %"88", align 8
  %"150" = inttoptr i64 %36 to ptr addrspace(1)
  store <8 x i8> %"83", ptr addrspace(1) %"150", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
