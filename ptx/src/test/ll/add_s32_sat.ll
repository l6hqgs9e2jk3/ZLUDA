; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @add_s32_sat(ptr addrspace(4) byref(i64) %"81", ptr addrspace(4) byref(i64) %"82") #0 {
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"80"

"80":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %2, ptr addrspace(5) %"83", align 8
  %3 = load i64, ptr addrspace(4) %"82", align 8
  store i64 %3, ptr addrspace(5) %"84", align 8
  %4 = load i64, ptr addrspace(5) %"83", align 8
  %"105" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"105", align 4
  store i32 %5, ptr addrspace(5) %"85", align 4
  %6 = load i64, ptr addrspace(5) %"83", align 8
  %"106" = inttoptr i64 %6 to ptr
  %"77" = getelementptr inbounds i8, ptr %"106", i64 4
  %7 = load i32, ptr %"77", align 4
  store i32 %7, ptr addrspace(5) %"86", align 4
  %8 = load i32, ptr addrspace(5) %"85", align 4
  %9 = load i32, ptr addrspace(5) %"86", align 4
  %"95" = call i32 @llvm.sadd.sat.i32(i32 %8, i32 %9)
  store i32 %"95", ptr addrspace(5) %"87", align 4
  %10 = load i32, ptr addrspace(5) %"85", align 4
  %11 = load i32, ptr addrspace(5) %"86", align 4
  %"98" = add i32 %10, %11
  store i32 %"98", ptr addrspace(5) %"88", align 4
  %12 = load i64, ptr addrspace(5) %"84", align 8
  %13 = load i32, ptr addrspace(5) %"87", align 4
  %"107" = inttoptr i64 %12 to ptr
  store i32 %13, ptr %"107", align 4
  %14 = load i64, ptr addrspace(5) %"84", align 8
  %"108" = inttoptr i64 %14 to ptr
  %"79" = getelementptr inbounds i8, ptr %"108", i64 4
  %15 = load i32, ptr addrspace(5) %"88", align 4
  store i32 %15, ptr %"79", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
