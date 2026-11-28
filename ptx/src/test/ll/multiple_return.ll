%struct.i32.i1 = type { i32, i1 }

; Function Attrs: denormal_fpenv(dynamic)
define hidden %struct.i32.i1 @do_something(i32 %"45") #0 {
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"87"

"87":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"92" = add i32 %"45", 1
  store i32 %"92", ptr addrspace(5) %"90", align 4
  store i1 true, ptr addrspace(5) %"91", align 1
  %2 = load i32, ptr addrspace(5) %"90", align 4
  %3 = load i1, ptr addrspace(5) %"91", align 1
  %4 = insertvalue %struct.i32.i1 undef, i32 %2, 0
  %5 = insertvalue %struct.i32.i1 %4, i1 %3, 1
  ret %struct.i32.i1 %5
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @multiple_return(ptr addrspace(4) byref(i64) %"94", ptr addrspace(4) byref(i64) %"95") #2 {
  %"96" = alloca i64, align 8, addrspace(5)
  %"97" = alloca i64, align 8, addrspace(5)
  %"98" = alloca i32, align 4, addrspace(5)
  %"99" = alloca i32, align 4, addrspace(5)
  %"100" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"88"

"88":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"94", align 8
  store i64 %2, ptr addrspace(5) %"96", align 8
  %3 = load i64, ptr addrspace(4) %"95", align 8
  store i64 %3, ptr addrspace(5) %"97", align 8
  %4 = load i64, ptr addrspace(5) %"96", align 8
  %"112" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"112", align 4
  store i32 %5, ptr addrspace(5) %"98", align 4
  %6 = load i32, ptr addrspace(5) %"98", align 4
  %7 = call %struct.i32.i1 @do_something(i32 %6)
  %"105" = extractvalue %struct.i32.i1 %7, 0
  %"106" = extractvalue %struct.i32.i1 %7, 1
  store i32 %"105", ptr addrspace(5) %"99", align 4
  store i1 %"106", ptr addrspace(5) %"100", align 1
  br label %"89"

"89":                                             ; preds = %"88"
  %8 = load i64, ptr addrspace(5) %"97", align 8
  %9 = load i32, ptr addrspace(5) %"99", align 4
  %"113" = inttoptr i64 %8 to ptr
  store i32 %9, ptr %"113", align 4
  %10 = load i1, ptr addrspace(5) %"100", align 1
  br i1 %10, label %"54", label %"55"

"54":                                             ; preds = %"89"
  %11 = load i64, ptr addrspace(5) %"97", align 8
  %"114" = inttoptr i64 %11 to ptr
  %"85" = getelementptr inbounds i8, ptr %"114", i64 4
  store i32 123, ptr %"85", align 4
  br label %"55"

"55":                                             ; preds = %"54", %"89"
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
