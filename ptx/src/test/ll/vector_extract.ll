; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector_extract(ptr addrspace(4) byref(i64) %"84", ptr addrspace(4) byref(i64) %"85") #0 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i16, align 2, addrspace(5)
  %"89" = alloca i16, align 2, addrspace(5)
  %"90" = alloca i16, align 2, addrspace(5)
  %"91" = alloca i16, align 2, addrspace(5)
  %"92" = alloca <4 x i16>, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"83"

"83":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %2, ptr addrspace(5) %"86", align 8
  %3 = load i64, ptr addrspace(4) %"85", align 8
  store i64 %3, ptr addrspace(5) %"87", align 8
  %4 = load i64, ptr addrspace(5) %"86", align 8
  %"123" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load <4 x i8>, ptr addrspace(1) %"123", align 4
  %"124" = extractelement <4 x i8> %5, i8 0
  %"125" = extractelement <4 x i8> %5, i8 1
  %"126" = extractelement <4 x i8> %5, i8 2
  %"127" = extractelement <4 x i8> %5, i8 3
  %"96" = zext i8 %"124" to i16
  %"97" = zext i8 %"125" to i16
  %"98" = zext i8 %"126" to i16
  %"99" = zext i8 %"127" to i16
  store i16 %"96", ptr addrspace(5) %"88", align 2
  store i16 %"97", ptr addrspace(5) %"89", align 2
  store i16 %"98", ptr addrspace(5) %"90", align 2
  store i16 %"99", ptr addrspace(5) %"91", align 2
  %6 = load i16, ptr addrspace(5) %"89", align 2
  %7 = load i16, ptr addrspace(5) %"90", align 2
  %8 = load i16, ptr addrspace(5) %"91", align 2
  %9 = load i16, ptr addrspace(5) %"88", align 2
  %10 = insertelement <4 x i16> undef, i16 %6, i8 0
  %11 = insertelement <4 x i16> %10, i16 %7, i8 1
  %12 = insertelement <4 x i16> %11, i16 %8, i8 2
  %"78" = insertelement <4 x i16> %12, i16 %9, i8 3
  store <4 x i16> %"78", ptr addrspace(5) %"92", align 8
  %13 = load <4 x i16>, ptr addrspace(5) %"92", align 8
  %"106" = extractelement <4 x i16> %13, i8 0
  %"107" = extractelement <4 x i16> %13, i8 1
  %"108" = extractelement <4 x i16> %13, i8 2
  %"109" = extractelement <4 x i16> %13, i8 3
  store i16 %"106", ptr addrspace(5) %"90", align 2
  store i16 %"107", ptr addrspace(5) %"91", align 2
  store i16 %"108", ptr addrspace(5) %"88", align 2
  store i16 %"109", ptr addrspace(5) %"89", align 2
  %14 = load i16, ptr addrspace(5) %"90", align 2
  %15 = load i16, ptr addrspace(5) %"91", align 2
  %16 = load i16, ptr addrspace(5) %"88", align 2
  %17 = load i16, ptr addrspace(5) %"89", align 2
  %18 = insertelement <4 x i16> undef, i16 %14, i8 0
  %19 = insertelement <4 x i16> %18, i16 %15, i8 1
  %20 = insertelement <4 x i16> %19, i16 %16, i8 2
  %"81" = insertelement <4 x i16> %20, i16 %17, i8 3
  %"114" = extractelement <4 x i16> %"81", i8 0
  %"115" = extractelement <4 x i16> %"81", i8 1
  %"116" = extractelement <4 x i16> %"81", i8 2
  %"117" = extractelement <4 x i16> %"81", i8 3
  store i16 %"114", ptr addrspace(5) %"91", align 2
  store i16 %"115", ptr addrspace(5) %"88", align 2
  store i16 %"116", ptr addrspace(5) %"89", align 2
  store i16 %"117", ptr addrspace(5) %"90", align 2
  %21 = load i16, ptr addrspace(5) %"88", align 2
  %22 = load i16, ptr addrspace(5) %"89", align 2
  %23 = load i16, ptr addrspace(5) %"90", align 2
  %24 = load i16, ptr addrspace(5) %"91", align 2
  %"128" = trunc i16 %21 to i8
  %"129" = trunc i16 %22 to i8
  %"130" = trunc i16 %23 to i8
  %"131" = trunc i16 %24 to i8
  %25 = insertelement <4 x i8> undef, i8 %"128", i8 0
  %26 = insertelement <4 x i8> %25, i8 %"129", i8 1
  %27 = insertelement <4 x i8> %26, i8 %"130", i8 2
  %"82" = insertelement <4 x i8> %27, i8 %"131", i8 3
  %28 = load i64, ptr addrspace(5) %"87", align 8
  %"132" = inttoptr i64 %28 to ptr addrspace(1)
  store <4 x i8> %"82", ptr addrspace(1) %"132", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
