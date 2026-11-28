; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @setp_pred2(ptr addrspace(4) byref(i64) %"106", ptr addrspace(4) byref(i64) %"107") #0 {
  %"108" = alloca i64, align 8, addrspace(5)
  %"109" = alloca i64, align 8, addrspace(5)
  %"110" = alloca i32, align 4, addrspace(5)
  %"111" = alloca i32, align 4, addrspace(5)
  %"112" = alloca i32, align 4, addrspace(5)
  %"113" = alloca i32, align 4, addrspace(5)
  %"114" = alloca i32, align 4, addrspace(5)
  %"115" = alloca i32, align 4, addrspace(5)
  %"116" = alloca i32, align 4, addrspace(5)
  %"117" = alloca i1, align 1, addrspace(5)
  %"118" = alloca i1, align 1, addrspace(5)
  %"119" = alloca i1, align 1, addrspace(5)
  %"120" = alloca i1, align 1, addrspace(5)
  %"121" = alloca i1, align 1, addrspace(5)
  %"122" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"105"

"105":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"106", align 8
  store i64 %2, ptr addrspace(5) %"108", align 8
  %3 = load i64, ptr addrspace(4) %"107", align 8
  store i64 %3, ptr addrspace(5) %"109", align 8
  %4 = load i64, ptr addrspace(5) %"108", align 8
  %"162" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"162", align 4
  store i32 %5, ptr addrspace(5) %"110", align 4
  %6 = load i64, ptr addrspace(5) %"108", align 8
  %"163" = inttoptr i64 %6 to ptr
  %"86" = getelementptr inbounds i8, ptr %"163", i64 4
  %7 = load i32, ptr %"86", align 4
  store i32 %7, ptr addrspace(5) %"111", align 4
  %8 = load i32, ptr addrspace(5) %"110", align 4
  %9 = load i32, ptr addrspace(5) %"111", align 4
  %10 = icmp ult i32 %8, %9
  %11 = xor i1 %10, true
  store i1 %10, ptr addrspace(5) %"117", align 1
  store i1 %11, ptr addrspace(5) %"118", align 1
  %12 = load i32, ptr addrspace(5) %"111", align 4
  %13 = load i32, ptr addrspace(5) %"110", align 4
  %14 = icmp ult i32 %12, %13
  %15 = xor i1 %14, true
  store i1 %14, ptr addrspace(5) %"122", align 1
  store i1 %15, ptr addrspace(5) %"119", align 1
  %16 = load i32, ptr addrspace(5) %"110", align 4
  %17 = load i32, ptr addrspace(5) %"111", align 4
  %18 = load i1, ptr addrspace(5) %"117", align 1
  %19 = icmp ult i32 %16, %17
  %20 = xor i1 %19, %18
  %21 = xor i1 %19, true
  %22 = xor i1 %21, %18
  store i1 %20, ptr addrspace(5) %"120", align 1
  store i1 %22, ptr addrspace(5) %"121", align 1
  %23 = load i1, ptr addrspace(5) %"117", align 1
  %"142" = select i1 %23, i32 1, i32 0
  store i32 %"142", ptr addrspace(5) %"112", align 4
  %24 = load i1, ptr addrspace(5) %"118", align 1
  %"144" = select i1 %24, i32 1, i32 0
  store i32 %"144", ptr addrspace(5) %"113", align 4
  %25 = load i1, ptr addrspace(5) %"119", align 1
  %"146" = select i1 %25, i32 1, i32 0
  store i32 %"146", ptr addrspace(5) %"114", align 4
  %26 = load i1, ptr addrspace(5) %"120", align 1
  %"148" = select i1 %26, i32 1, i32 0
  store i32 %"148", ptr addrspace(5) %"115", align 4
  %27 = load i1, ptr addrspace(5) %"121", align 1
  %"150" = select i1 %27, i32 1, i32 0
  store i32 %"150", ptr addrspace(5) %"116", align 4
  %28 = load i64, ptr addrspace(5) %"109", align 8
  %29 = load i32, ptr addrspace(5) %"112", align 4
  %"164" = inttoptr i64 %28 to ptr
  store i32 %29, ptr %"164", align 4
  %30 = load i64, ptr addrspace(5) %"109", align 8
  %"165" = inttoptr i64 %30 to ptr
  %"98" = getelementptr inbounds i8, ptr %"165", i64 4
  %31 = load i32, ptr addrspace(5) %"113", align 4
  store i32 %31, ptr %"98", align 4
  %32 = load i64, ptr addrspace(5) %"109", align 8
  %"166" = inttoptr i64 %32 to ptr
  %"100" = getelementptr inbounds i8, ptr %"166", i64 8
  %33 = load i32, ptr addrspace(5) %"114", align 4
  store i32 %33, ptr %"100", align 4
  %34 = load i64, ptr addrspace(5) %"109", align 8
  %"167" = inttoptr i64 %34 to ptr
  %"102" = getelementptr inbounds i8, ptr %"167", i64 12
  %35 = load i32, ptr addrspace(5) %"115", align 4
  store i32 %35, ptr %"102", align 4
  %36 = load i64, ptr addrspace(5) %"109", align 8
  %"168" = inttoptr i64 %36 to ptr
  %"104" = getelementptr inbounds i8, ptr %"168", i64 16
  %37 = load i32, ptr addrspace(5) %"116", align 4
  store i32 %37, ptr %"104", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
