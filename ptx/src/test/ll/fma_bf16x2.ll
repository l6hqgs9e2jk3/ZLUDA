; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @fma_bf16x2(ptr addrspace(4) byref(i64) %"80", ptr addrspace(4) byref(i64) %"81") #0 {
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i32, align 4, addrspace(5)
  %"85" = alloca i32, align 4, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"79"

"79":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %2, ptr addrspace(5) %"82", align 8
  %3 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %3, ptr addrspace(5) %"83", align 8
  %4 = load i64, ptr addrspace(5) %"82", align 8
  %"101" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"101", align 4
  store i32 %5, ptr addrspace(5) %"84", align 4
  %6 = load i64, ptr addrspace(5) %"82", align 8
  %"102" = inttoptr i64 %6 to ptr
  %"76" = getelementptr inbounds i8, ptr %"102", i64 4
  %7 = load i32, ptr %"76", align 4
  store i32 %7, ptr addrspace(5) %"85", align 4
  %8 = load i64, ptr addrspace(5) %"82", align 8
  %"103" = inttoptr i64 %8 to ptr
  %"78" = getelementptr inbounds i8, ptr %"103", i64 8
  %9 = load i32, ptr %"78", align 4
  store i32 %9, ptr addrspace(5) %"86", align 4
  %10 = load i32, ptr addrspace(5) %"84", align 4
  %11 = load i32, ptr addrspace(5) %"85", align 4
  %12 = load i32, ptr addrspace(5) %"86", align 4
  %"105" = bitcast i32 %10 to <2 x bfloat>
  %"106" = bitcast i32 %11 to <2 x bfloat>
  %"107" = bitcast i32 %12 to <2 x bfloat>
  %"104" = call <2 x bfloat> @llvm.fma.v2bf16(<2 x bfloat> %"105", <2 x bfloat> %"106", <2 x bfloat> %"107")
  %"95" = bitcast <2 x bfloat> %"104" to i32
  store i32 %"95", ptr addrspace(5) %"84", align 4
  %13 = load i64, ptr addrspace(5) %"83", align 8
  %14 = load i32, ptr addrspace(5) %"84", align 4
  %"108" = inttoptr i64 %13 to ptr
  store i32 %14, ptr %"108", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x bfloat> @llvm.fma.v2bf16(<2 x bfloat>, <2 x bfloat>, <2 x bfloat>) #2

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
