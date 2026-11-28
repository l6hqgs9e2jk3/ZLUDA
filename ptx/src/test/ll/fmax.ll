; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @fmax(ptr addrspace(4) byref(i64) %"79", ptr addrspace(4) byref(i64) %"80") #0 {
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca half, align 2, addrspace(5)
  %"84" = alloca half, align 2, addrspace(5)
  %"85" = alloca half, align 2, addrspace(5)
  %"86" = alloca half, align 2, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"78"

"78":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %2, ptr addrspace(5) %"81", align 8
  %3 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %3, ptr addrspace(5) %"82", align 8
  %4 = load i64, ptr addrspace(5) %"81", align 8
  %"99" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"99", align 2
  %"89" = bitcast i16 %5 to half
  store half %"89", ptr addrspace(5) %"83", align 2
  %6 = load i64, ptr addrspace(5) %"81", align 8
  %"100" = inttoptr i64 %6 to ptr
  %"77" = getelementptr inbounds i8, ptr %"100", i64 2
  %7 = load i16, ptr %"77", align 2
  %"92" = bitcast i16 %7 to half
  store half %"92", ptr addrspace(5) %"84", align 2
  %8 = load half, ptr addrspace(5) %"84", align 2
  %9 = load half, ptr addrspace(5) %"83", align 2
  %10 = call half @llvm.maximumnum.f16(half %8, half %9)
  store half %10, ptr addrspace(5) %"85", align 2
  %11 = load i64, ptr addrspace(5) %"82", align 8
  %12 = load half, ptr addrspace(5) %"85", align 2
  %"102" = inttoptr i64 %11 to ptr
  %"103" = bitcast half %12 to i16
  store i16 %"103", ptr %"102", align 2
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.maximumnum.f16(half, half) #2

attributes #0 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
