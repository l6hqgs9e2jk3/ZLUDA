; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @max(ptr addrspace(4) byref(i64) %"77", ptr addrspace(4) byref(i64) %"78") #0 {
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i32, align 4, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %2, ptr addrspace(5) %"79", align 8
  %3 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %3, ptr addrspace(5) %"80", align 8
  %4 = load i64, ptr addrspace(5) %"79", align 8
  %"94" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"94", align 4
  store i32 %5, ptr addrspace(5) %"81", align 4
  %6 = load i64, ptr addrspace(5) %"79", align 8
  %"95" = inttoptr i64 %6 to ptr
  %"75" = getelementptr inbounds i8, ptr %"95", i64 4
  %7 = load i32, ptr %"75", align 4
  store i32 %7, ptr addrspace(5) %"82", align 4
  %8 = load i32, ptr addrspace(5) %"81", align 4
  %9 = load i32, ptr addrspace(5) %"82", align 4
  %10 = call i32 @llvm.smax.i32(i32 %8, i32 %9)
  store i32 %10, ptr addrspace(5) %"81", align 4
  %11 = load i64, ptr addrspace(5) %"80", align 8
  %12 = load i32, ptr addrspace(5) %"81", align 4
  %"96" = inttoptr i64 %11 to ptr
  store i32 %12, ptr %"96", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
