; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vshr_clamp(ptr addrspace(4) byref(i64) %"84", ptr addrspace(4) byref(i64) %"85") #0 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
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
  store i32 %5, ptr addrspace(5) %"89", align 4
  %6 = load i64, ptr addrspace(5) %"86", align 8
  %"112" = inttoptr i64 %6 to ptr
  %"77" = getelementptr inbounds i8, ptr %"112", i64 4
  %7 = load i32, ptr %"77", align 4
  store i32 %7, ptr addrspace(5) %"90", align 4
  %8 = load i64, ptr addrspace(5) %"86", align 8
  %"113" = inttoptr i64 %8 to ptr
  %"79" = getelementptr inbounds i8, ptr %"113", i64 8
  %9 = load i32, ptr %"79", align 4
  store i32 %9, ptr addrspace(5) %"91", align 4
  %10 = load i32, ptr addrspace(5) %"89", align 4
  %11 = load i32, ptr addrspace(5) %"90", align 4
  %12 = load i32, ptr addrspace(5) %"91", align 4
  %13 = lshr i32 %10, %11
  %14 = icmp uge i32 %11, 32
  %15 = select i1 %14, i32 0, i32 %13
  %"100" = add i32 %15, %12
  store i32 %"100", ptr addrspace(5) %"88", align 4
  %16 = load i64, ptr addrspace(5) %"87", align 8
  %17 = load i32, ptr addrspace(5) %"88", align 4
  %"114" = inttoptr i64 %16 to ptr
  store i32 %17, ptr %"114", align 4
  %18 = load i32, ptr addrspace(5) %"89", align 4
  %19 = load i32, ptr addrspace(5) %"91", align 4
  %20 = lshr i32 %18, 32
  %21 = select i1 true, i32 0, i32 %20
  %"106" = add i32 %21, %19
  store i32 %"106", ptr addrspace(5) %"88", align 4
  %22 = load i64, ptr addrspace(5) %"87", align 8
  %"115" = inttoptr i64 %22 to ptr
  %"82" = getelementptr inbounds i8, ptr %"115", i64 4
  %23 = load i32, ptr addrspace(5) %"88", align 4
  store i32 %23, ptr %"82", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
