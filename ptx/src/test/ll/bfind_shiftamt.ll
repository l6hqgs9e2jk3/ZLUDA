; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @bfind_shiftamt(ptr addrspace(4) byref(i64) %"84", ptr addrspace(4) byref(i64) %"85") #0 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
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
  %"111" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"111", align 4
  store i32 %5, ptr addrspace(5) %"88", align 4
  %6 = load i64, ptr addrspace(5) %"86", align 8
  %"112" = inttoptr i64 %6 to ptr
  %"76" = getelementptr inbounds i8, ptr %"112", i64 4
  %7 = load i32, ptr %"76", align 4
  store i32 %7, ptr addrspace(5) %"89", align 4
  %8 = load i64, ptr addrspace(5) %"86", align 8
  %"113" = inttoptr i64 %8 to ptr
  %"78" = getelementptr inbounds i8, ptr %"113", i64 8
  %9 = load i32, ptr %"78", align 4
  store i32 %9, ptr addrspace(5) %"90", align 4
  %10 = load i32, ptr addrspace(5) %"88", align 4
  %11 = icmp eq i32 %10, 0
  %12 = call i32 @llvm.ctlz.i32(i32 %10, i1 false)
  %"114" = select i1 %11, i32 -1, i32 %12
  store i32 %"114", ptr addrspace(5) %"88", align 4
  %13 = load i32, ptr addrspace(5) %"89", align 4
  %14 = icmp eq i32 %13, 0
  %15 = call i32 @llvm.ctlz.i32(i32 %13, i1 false)
  %"116" = select i1 %14, i32 -1, i32 %15
  store i32 %"116", ptr addrspace(5) %"89", align 4
  %16 = load i32, ptr addrspace(5) %"90", align 4
  %17 = icmp eq i32 %16, 0
  %18 = call i32 @llvm.ctlz.i32(i32 %16, i1 false)
  %"118" = select i1 %17, i32 -1, i32 %18
  store i32 %"118", ptr addrspace(5) %"90", align 4
  %19 = load i64, ptr addrspace(5) %"87", align 8
  %20 = load i32, ptr addrspace(5) %"88", align 4
  %"120" = inttoptr i64 %19 to ptr
  store i32 %20, ptr %"120", align 4
  %21 = load i64, ptr addrspace(5) %"87", align 8
  %"121" = inttoptr i64 %21 to ptr
  %"80" = getelementptr inbounds i8, ptr %"121", i64 4
  %22 = load i32, ptr addrspace(5) %"89", align 4
  store i32 %22, ptr %"80", align 4
  %23 = load i64, ptr addrspace(5) %"87", align 8
  %"122" = inttoptr i64 %23 to ptr
  %"82" = getelementptr inbounds i8, ptr %"122", i64 8
  %24 = load i32, ptr addrspace(5) %"90", align 4
  store i32 %24, ptr %"82", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctlz.i32(i32, i1 immarg) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
