; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mul24_hi_s32(ptr addrspace(4) byref(i64) %"76", ptr addrspace(4) byref(i64) %"77") #0 {
  %"78" = alloca i64, align 8, addrspace(5)
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i32, align 4, addrspace(5)
  %"81" = alloca i32, align 4, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"75"

"75":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"76", align 8
  store i64 %2, ptr addrspace(5) %"78", align 8
  %3 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %3, ptr addrspace(5) %"79", align 8
  %4 = load i64, ptr addrspace(5) %"78", align 8
  %"94" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"94", align 4
  store i32 %5, ptr addrspace(5) %"80", align 4
  %6 = load i32, ptr addrspace(5) %"80", align 4
  %"87" = sub i32 0, %6
  store i32 %"87", ptr addrspace(5) %"81", align 4
  %7 = load i32, ptr addrspace(5) %"81", align 4
  %8 = load i32, ptr addrspace(5) %"80", align 4
  %9 = call i32 @llvm.amdgcn.mul.i24.i32(i32 %7, i32 %8)
  %10 = call i32 @llvm.amdgcn.mulhi.i24(i32 %7, i32 %8)
  %11 = lshr i32 %9, 16
  %12 = shl i32 %10, 16
  %"89" = or i32 %11, %12
  store i32 %"89", ptr addrspace(5) %"82", align 4
  %13 = load i64, ptr addrspace(5) %"79", align 8
  %14 = load i32, ptr addrspace(5) %"82", align 4
  %"95" = inttoptr i64 %13 to ptr
  store i32 %14, ptr %"95", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.amdgcn.mul.i24.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.amdgcn.mulhi.i24(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
