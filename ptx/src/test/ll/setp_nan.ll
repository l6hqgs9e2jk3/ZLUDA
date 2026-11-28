; Function Attrs: denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @setp_nan(ptr addrspace(4) byref(i64) %"127", ptr addrspace(4) byref(i64) %"128") #0 {
  %"129" = alloca i64, align 8, addrspace(5)
  %"130" = alloca i64, align 8, addrspace(5)
  %"131" = alloca float, align 4, addrspace(5)
  %"132" = alloca float, align 4, addrspace(5)
  %"133" = alloca float, align 4, addrspace(5)
  %"134" = alloca float, align 4, addrspace(5)
  %"135" = alloca float, align 4, addrspace(5)
  %"136" = alloca float, align 4, addrspace(5)
  %"137" = alloca float, align 4, addrspace(5)
  %"138" = alloca float, align 4, addrspace(5)
  %"139" = alloca i32, align 4, addrspace(5)
  %"140" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"126"

"126":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"127", align 8
  store i64 %2, ptr addrspace(5) %"129", align 8
  %3 = load i64, ptr addrspace(4) %"128", align 8
  store i64 %3, ptr addrspace(5) %"130", align 8
  %4 = load i64, ptr addrspace(5) %"129", align 8
  %"195" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"195", align 4
  store float %5, ptr addrspace(5) %"131", align 4
  %6 = load i64, ptr addrspace(5) %"129", align 8
  %"196" = inttoptr i64 %6 to ptr
  %"99" = getelementptr inbounds i8, ptr %"196", i64 4
  %7 = load float, ptr %"99", align 4
  store float %7, ptr addrspace(5) %"132", align 4
  %8 = load i64, ptr addrspace(5) %"129", align 8
  %"197" = inttoptr i64 %8 to ptr
  %"101" = getelementptr inbounds i8, ptr %"197", i64 8
  %9 = load float, ptr %"101", align 4
  store float %9, ptr addrspace(5) %"133", align 4
  %10 = load i64, ptr addrspace(5) %"129", align 8
  %"198" = inttoptr i64 %10 to ptr
  %"103" = getelementptr inbounds i8, ptr %"198", i64 12
  %11 = load float, ptr %"103", align 4
  store float %11, ptr addrspace(5) %"134", align 4
  %12 = load i64, ptr addrspace(5) %"129", align 8
  %"199" = inttoptr i64 %12 to ptr
  %"105" = getelementptr inbounds i8, ptr %"199", i64 16
  %13 = load float, ptr %"105", align 4
  store float %13, ptr addrspace(5) %"135", align 4
  %14 = load i64, ptr addrspace(5) %"129", align 8
  %"200" = inttoptr i64 %14 to ptr
  %"107" = getelementptr inbounds i8, ptr %"200", i64 20
  %15 = load float, ptr %"107", align 4
  store float %15, ptr addrspace(5) %"136", align 4
  %16 = load i64, ptr addrspace(5) %"129", align 8
  %"201" = inttoptr i64 %16 to ptr
  %"109" = getelementptr inbounds i8, ptr %"201", i64 24
  %17 = load float, ptr %"109", align 4
  store float %17, ptr addrspace(5) %"137", align 4
  %18 = load i64, ptr addrspace(5) %"129", align 8
  %"202" = inttoptr i64 %18 to ptr
  %"111" = getelementptr inbounds i8, ptr %"202", i64 28
  %19 = load float, ptr %"111", align 4
  store float %19, ptr addrspace(5) %"138", align 4
  %20 = load float, ptr addrspace(5) %"131", align 4
  %21 = load float, ptr addrspace(5) %"132", align 4
  %22 = fcmp uno float %20, %21
  store i1 %22, ptr addrspace(5) %"140", align 1
  %23 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %23, label %"57", label %"58"

"57":                                             ; preds = %"126"
  store i32 1, ptr addrspace(5) %"139", align 4
  br label %"58"

"58":                                             ; preds = %"57", %"126"
  %24 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %24, label %"60", label %"59"

"59":                                             ; preds = %"58"
  store i32 0, ptr addrspace(5) %"139", align 4
  br label %"60"

"60":                                             ; preds = %"59", %"58"
  %25 = load i64, ptr addrspace(5) %"130", align 8
  %26 = load i32, ptr addrspace(5) %"139", align 4
  %"203" = inttoptr i64 %25 to ptr
  store i32 %26, ptr %"203", align 4
  %27 = load float, ptr addrspace(5) %"133", align 4
  %28 = load float, ptr addrspace(5) %"134", align 4
  %29 = fcmp uno float %27, %28
  store i1 %29, ptr addrspace(5) %"140", align 1
  %30 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %30, label %"61", label %"62"

"61":                                             ; preds = %"60"
  store i32 1, ptr addrspace(5) %"139", align 4
  br label %"62"

"62":                                             ; preds = %"61", %"60"
  %31 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %31, label %"64", label %"63"

"63":                                             ; preds = %"62"
  store i32 0, ptr addrspace(5) %"139", align 4
  br label %"64"

"64":                                             ; preds = %"63", %"62"
  %32 = load i64, ptr addrspace(5) %"130", align 8
  %"204" = inttoptr i64 %32 to ptr
  %"117" = getelementptr inbounds i8, ptr %"204", i64 4
  %33 = load i32, ptr addrspace(5) %"139", align 4
  store i32 %33, ptr %"117", align 4
  %34 = load float, ptr addrspace(5) %"135", align 4
  %35 = load float, ptr addrspace(5) %"136", align 4
  %36 = fcmp uno float %34, %35
  store i1 %36, ptr addrspace(5) %"140", align 1
  %37 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %37, label %"65", label %"66"

"65":                                             ; preds = %"64"
  store i32 1, ptr addrspace(5) %"139", align 4
  br label %"66"

"66":                                             ; preds = %"65", %"64"
  %38 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %38, label %"68", label %"67"

"67":                                             ; preds = %"66"
  store i32 0, ptr addrspace(5) %"139", align 4
  br label %"68"

"68":                                             ; preds = %"67", %"66"
  %39 = load i64, ptr addrspace(5) %"130", align 8
  %"205" = inttoptr i64 %39 to ptr
  %"121" = getelementptr inbounds i8, ptr %"205", i64 8
  %40 = load i32, ptr addrspace(5) %"139", align 4
  store i32 %40, ptr %"121", align 4
  %41 = load float, ptr addrspace(5) %"137", align 4
  %42 = load float, ptr addrspace(5) %"138", align 4
  %43 = fcmp uno float %41, %42
  store i1 %43, ptr addrspace(5) %"140", align 1
  %44 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %44, label %"69", label %"70"

"69":                                             ; preds = %"68"
  store i32 1, ptr addrspace(5) %"139", align 4
  br label %"70"

"70":                                             ; preds = %"69", %"68"
  %45 = load i1, ptr addrspace(5) %"140", align 1
  br i1 %45, label %"72", label %"71"

"71":                                             ; preds = %"70"
  store i32 0, ptr addrspace(5) %"139", align 4
  br label %"72"

"72":                                             ; preds = %"71", %"70"
  %46 = load i64, ptr addrspace(5) %"130", align 8
  %"206" = inttoptr i64 %46 to ptr
  %"125" = getelementptr inbounds i8, ptr %"206", i64 12
  %47 = load i32, ptr addrspace(5) %"139", align 4
  store i32 %47, ptr %"125", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
