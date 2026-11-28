; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @sad_s64(ptr addrspace(4) byref(i64) %"84", ptr addrspace(4) byref(i64) %"85") #0 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i64, align 8, addrspace(5)
  %"92" = alloca i64, align 8, addrspace(5)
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
  %"113" = inttoptr i64 %4 to ptr
  %5 = load i64, ptr %"113", align 8
  store i64 %5, ptr addrspace(5) %"88", align 8
  %6 = load i64, ptr addrspace(5) %"86", align 8
  %"114" = inttoptr i64 %6 to ptr
  %"78" = getelementptr inbounds i8, ptr %"114", i64 8
  %7 = load i64, ptr %"78", align 8
  store i64 %7, ptr addrspace(5) %"89", align 8
  %8 = load i64, ptr addrspace(5) %"86", align 8
  %"115" = inttoptr i64 %8 to ptr
  %"80" = getelementptr inbounds i8, ptr %"115", i64 16
  %9 = load i64, ptr %"80", align 8
  store i64 %9, ptr addrspace(5) %"90", align 8
  %10 = load i64, ptr addrspace(5) %"88", align 8
  %11 = load i64, ptr addrspace(5) %"89", align 8
  %12 = load i64, ptr addrspace(5) %"90", align 8
  %13 = icmp slt i64 %10, %11
  %14 = sub i64 %10, %11
  %15 = sub i64 %11, %10
  %16 = select i1 %13, i64 %15, i64 %14
  %"101" = add i64 %16, %12
  store i64 %"101", ptr addrspace(5) %"91", align 8
  %17 = load i64, ptr addrspace(5) %"89", align 8
  %18 = load i64, ptr addrspace(5) %"88", align 8
  %19 = load i64, ptr addrspace(5) %"90", align 8
  %20 = icmp slt i64 %17, %18
  %21 = sub i64 %17, %18
  %22 = sub i64 %18, %17
  %23 = select i1 %20, i64 %22, i64 %21
  %"105" = add i64 %23, %19
  store i64 %"105", ptr addrspace(5) %"92", align 8
  %24 = load i64, ptr addrspace(5) %"87", align 8
  %25 = load i64, ptr addrspace(5) %"91", align 8
  %"116" = inttoptr i64 %24 to ptr
  store i64 %25, ptr %"116", align 8
  %26 = load i64, ptr addrspace(5) %"87", align 8
  %"117" = inttoptr i64 %26 to ptr
  %"82" = getelementptr inbounds i8, ptr %"117", i64 8
  %27 = load i64, ptr addrspace(5) %"92", align 8
  store i64 %27, ptr %"82", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
