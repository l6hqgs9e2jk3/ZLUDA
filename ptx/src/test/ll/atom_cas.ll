; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @atom_cas(ptr addrspace(4) byref(i64) %"82", ptr addrspace(4) byref(i64) %"83") #0 {
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  %"86" = alloca i32, align 4, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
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
  %"101" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"101", align 4
  store i32 %5, ptr addrspace(5) %"86", align 4
  %6 = load i64, ptr addrspace(5) %"84", align 8
  %"102" = inttoptr i64 %6 to ptr
  %"75" = getelementptr inbounds i8, ptr %"102", i64 4
  %7 = load i32, ptr addrspace(5) %"86", align 4
  %8 = cmpxchg ptr %"75", i32 %7, i32 100 syncscope("agent-one-as") monotonic monotonic, align 4
  %"103" = extractvalue { i32, i1 } %8, 0
  store i32 %"103", ptr addrspace(5) %"86", align 4
  %9 = load i64, ptr addrspace(5) %"84", align 8
  %"105" = inttoptr i64 %9 to ptr
  %"78" = getelementptr inbounds i8, ptr %"105", i64 4
  %10 = load i32, ptr %"78", align 4
  store i32 %10, ptr addrspace(5) %"87", align 4
  %11 = load i64, ptr addrspace(5) %"85", align 8
  %12 = load i32, ptr addrspace(5) %"86", align 4
  %"106" = inttoptr i64 %11 to ptr
  store i32 %12, ptr %"106", align 4
  %13 = load i64, ptr addrspace(5) %"85", align 8
  %"107" = inttoptr i64 %13 to ptr
  %"80" = getelementptr inbounds i8, ptr %"107", i64 4
  %14 = load i32, ptr addrspace(5) %"87", align 4
  store i32 %14, ptr %"80", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
