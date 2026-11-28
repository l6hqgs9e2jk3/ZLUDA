; Function Attrs: denormal_fpenv(ieee)
define amdgpu_kernel void @uint_to_fp_bf16(ptr addrspace(4) byref(i64) %"97", ptr addrspace(4) byref(i64) %"98") #0 {
  %"99" = alloca i64, align 8, addrspace(5)
  %"100" = alloca i64, align 8, addrspace(5)
  %"101" = alloca i16, align 2, addrspace(5)
  %"102" = alloca i1, align 1, addrspace(5)
  %"103" = alloca i16, align 2, addrspace(5)
  %"104" = alloca i32, align 4, addrspace(5)
  %"105" = alloca float, align 4, addrspace(5)
  %"106" = alloca i32, align 4, addrspace(5)
  %"107" = alloca i32, align 4, addrspace(5)
  %"108" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"96"

"96":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"97", align 8
  store i64 %2, ptr addrspace(5) %"99", align 8
  %3 = load i64, ptr addrspace(4) %"98", align 8
  store i64 %3, ptr addrspace(5) %"100", align 8
  %4 = load i64, ptr addrspace(5) %"99", align 8
  %"135" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"135", align 4
  store i32 %5, ptr addrspace(5) %"106", align 4
  %6 = load i32, ptr addrspace(5) %"106", align 4
  %7 = icmp eq i32 %6, 1
  store i1 %7, ptr addrspace(5) %"102", align 1
  %8 = load i64, ptr addrspace(5) %"99", align 8
  %"137" = inttoptr i64 %8 to ptr
  %"89" = getelementptr inbounds i8, ptr %"137", i64 4
  %9 = load i32, ptr %"89", align 4
  store i32 %9, ptr addrspace(5) %"107", align 4
  %10 = load i32, ptr addrspace(5) %"107", align 4
  %11 = icmp eq i32 %10, 2
  store i1 %11, ptr addrspace(5) %"108", align 1
  %12 = load i1, ptr addrspace(5) %"108", align 1
  br i1 %12, label %"45", label %"59"

"59":                                             ; preds = %"96"
  %13 = load i32, ptr addrspace(5) %"107", align 4
  %14 = icmp eq i32 %13, 3
  store i1 %14, ptr addrspace(5) %"108", align 1
  %15 = load i1, ptr addrspace(5) %"108", align 1
  br i1 %15, label %"46", label %"61"

"61":                                             ; preds = %"59"
  br label %"47"

"45":                                             ; preds = %"96"
  %16 = load i1, ptr addrspace(5) %"102", align 1
  %"123" = select i1 %16, i32 1, i32 0
  store i32 %"123", ptr addrspace(5) %"104", align 4
  %17 = load i64, ptr addrspace(5) %"100", align 8
  %18 = load i32, ptr addrspace(5) %"104", align 4
  %"138" = inttoptr i64 %17 to ptr addrspace(1)
  store i32 %18, ptr addrspace(1) %"138", align 4
  br label %"47"

"46":                                             ; preds = %"59"
  %19 = load i1, ptr addrspace(5) %"102", align 1
  %"127" = select i1 %19, i32 1, i32 0
  store i32 %"127", ptr addrspace(5) %"104", align 4
  %20 = load i32, ptr addrspace(5) %"104", align 4
  %"129" = uitofp i32 %20 to float
  store float %"129", ptr addrspace(5) %"105", align 4
  %21 = load float, ptr addrspace(5) %"105", align 4
  %"139" = fptrunc float %21 to bfloat
  %"131" = bitcast bfloat %"139" to i16
  store i16 %"131", ptr addrspace(5) %"101", align 2
  %22 = load i64, ptr addrspace(5) %"100", align 8
  %23 = load i16, ptr addrspace(5) %"101", align 2
  %"140" = inttoptr i64 %22 to ptr addrspace(1)
  store i16 %23, ptr addrspace(1) %"140", align 2
  br label %"47"

"47":                                             ; preds = %"46", %"45", %"61"
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
