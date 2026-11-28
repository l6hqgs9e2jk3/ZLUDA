; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @cvt_pack(ptr addrspace(4) byref(i64) %"84", ptr addrspace(4) byref(i64) %"85") #0 {
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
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
  %5 = load i32, ptr %"113", align 4
  store i32 %5, ptr addrspace(5) %"88", align 4
  %6 = load i64, ptr addrspace(5) %"86", align 8
  %"114" = inttoptr i64 %6 to ptr
  %"78" = getelementptr inbounds i8, ptr %"114", i64 4
  %7 = load i32, ptr %"78", align 4
  store i32 %7, ptr addrspace(5) %"89", align 4
  %8 = load i64, ptr addrspace(5) %"86", align 8
  %"115" = inttoptr i64 %8 to ptr
  %"80" = getelementptr inbounds i8, ptr %"115", i64 8
  %9 = load i32, ptr %"80", align 4
  store i32 %9, ptr addrspace(5) %"90", align 4
  %10 = load i32, ptr addrspace(5) %"88", align 4
  %11 = load i32, ptr addrspace(5) %"89", align 4
  %12 = load i32, ptr addrspace(5) %"90", align 4
  %13 = call i32 @llvm.smax.i32(i32 %10, i32 0)
  %14 = call i32 @llvm.smin.i32(i32 %13, i32 255)
  %15 = call i32 @llvm.smax.i32(i32 %11, i32 0)
  %16 = call i32 @llvm.smin.i32(i32 %15, i32 255)
  %17 = shl i32 %14, 8
  %18 = shl i32 %12, 16
  %19 = or i32 %17, %16
  %"101" = or i32 %19, %18
  store i32 %"101", ptr addrspace(5) %"91", align 4
  %20 = load i32, ptr addrspace(5) %"88", align 4
  %21 = load i32, ptr addrspace(5) %"89", align 4
  %22 = load i32, ptr addrspace(5) %"90", align 4
  %23 = call i32 @llvm.smax.i32(i32 %20, i32 -128)
  %24 = call i32 @llvm.smin.i32(i32 %23, i32 127)
  %25 = call i32 @llvm.smax.i32(i32 %21, i32 -128)
  %26 = call i32 @llvm.smin.i32(i32 %25, i32 127)
  %27 = trunc i32 %24 to i8
  %28 = zext i8 %27 to i32
  %29 = trunc i32 %26 to i8
  %30 = zext i8 %29 to i32
  %31 = shl i32 %28, 8
  %32 = shl i32 %22, 16
  %33 = or i32 %31, %30
  %"105" = or i32 %33, %32
  store i32 %"105", ptr addrspace(5) %"92", align 4
  %34 = load i64, ptr addrspace(5) %"87", align 8
  %35 = load i32, ptr addrspace(5) %"91", align 4
  %"120" = inttoptr i64 %34 to ptr
  store i32 %35, ptr %"120", align 4
  %36 = load i64, ptr addrspace(5) %"87", align 8
  %"122" = inttoptr i64 %36 to ptr
  %"82" = getelementptr inbounds i8, ptr %"122", i64 4
  %37 = load i32, ptr addrspace(5) %"92", align 4
  store i32 %37, ptr %"82", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
