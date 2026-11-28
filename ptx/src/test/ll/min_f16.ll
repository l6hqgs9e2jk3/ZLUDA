; Function Attrs: denormal_fpenv(float: preservesign)
define amdgpu_kernel void @min_f16(ptr addrspace(4) byref(i64) %"77", ptr addrspace(4) byref(i64) %"78") #0 {
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca half, align 2, addrspace(5)
  %"82" = alloca half, align 2, addrspace(5)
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
  %"95" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"95", align 2
  %"85" = bitcast i16 %5 to half
  store half %"85", ptr addrspace(5) %"81", align 2
  %6 = load i64, ptr addrspace(5) %"79", align 8
  %"96" = inttoptr i64 %6 to ptr
  %"75" = getelementptr inbounds i8, ptr %"96", i64 2
  %7 = load i16, ptr %"75", align 2
  %"88" = bitcast i16 %7 to half
  store half %"88", ptr addrspace(5) %"82", align 2
  %8 = load half, ptr addrspace(5) %"81", align 2
  %9 = load half, ptr addrspace(5) %"82", align 2
  %10 = call half @llvm.minimumnum.f16(half %8, half %9)
  store half %10, ptr addrspace(5) %"81", align 2
  %11 = load i64, ptr addrspace(5) %"80", align 8
  %12 = load half, ptr addrspace(5) %"81", align 2
  %"98" = inttoptr i64 %11 to ptr
  %"99" = bitcast half %12 to i16
  store i16 %"99", ptr %"98", align 2
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.minimumnum.f16(half, half) #2

attributes #0 = { denormal_fpenv(float: preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
