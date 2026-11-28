; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @atom_inc(ptr addrspace(4) byref(i64) %"82", ptr addrspace(4) byref(i64) %"83") #0 {
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"81"

"81":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"82", align 8
  store i64 %2, ptr addrspace(5) %"84", align 8
  %3 = load i64, ptr addrspace(4) %"83", align 8
  store i64 %3, ptr addrspace(5) %"85", align 8
  %4 = load i64, ptr addrspace(5) %"84", align 8
  %"103" = inttoptr i64 %4 to ptr
  %5 = atomicrmw uinc_wrap ptr %"103", i32 101 syncscope("agent-one-as") monotonic, align 4
  store i32 %5, ptr addrspace(5) %"86", align 4
  %6 = load i64, ptr addrspace(5) %"84", align 8
  %"104" = inttoptr i64 %6 to ptr addrspace(1)
  %7 = atomicrmw uinc_wrap ptr addrspace(1) %"104", i32 101 syncscope("agent-one-as") monotonic, align 4
  store i32 %7, ptr addrspace(5) %"87", align 4
  %8 = load i64, ptr addrspace(5) %"84", align 8
  %"105" = inttoptr i64 %8 to ptr
  %9 = load i32, ptr %"105", align 4
  store i32 %9, ptr addrspace(5) %"88", align 4
  %10 = load i64, ptr addrspace(5) %"85", align 8
  %11 = load i32, ptr addrspace(5) %"86", align 4
  %"106" = inttoptr i64 %10 to ptr
  store i32 %11, ptr %"106", align 4
  %12 = load i64, ptr addrspace(5) %"85", align 8
  %"107" = inttoptr i64 %12 to ptr
  %"78" = getelementptr inbounds i8, ptr %"107", i64 4
  %13 = load i32, ptr addrspace(5) %"87", align 4
  store i32 %13, ptr %"78", align 4
  %14 = load i64, ptr addrspace(5) %"85", align 8
  %"108" = inttoptr i64 %14 to ptr
  %"80" = getelementptr inbounds i8, ptr %"108", i64 8
  %15 = load i32, ptr addrspace(5) %"88", align 4
  store i32 %15, ptr %"80", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
