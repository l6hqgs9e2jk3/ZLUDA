; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @pred_not(ptr addrspace(4) byref(i64) %"85", ptr addrspace(4) byref(i64) %"86") #0 {
  %"87" = alloca i64, align 8, addrspace(5)
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i64, align 8, addrspace(5)
  %"92" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"84"

"84":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"85", align 8
  store i64 %2, ptr addrspace(5) %"87", align 8
  %3 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %3, ptr addrspace(5) %"88", align 8
  %4 = load i64, ptr addrspace(5) %"87", align 8
  %"110" = inttoptr i64 %4 to ptr
  %5 = load i64, ptr %"110", align 8
  store i64 %5, ptr addrspace(5) %"89", align 8
  %6 = load i64, ptr addrspace(5) %"87", align 8
  %"111" = inttoptr i64 %6 to ptr
  %"81" = getelementptr inbounds i8, ptr %"111", i64 8
  %7 = load i64, ptr %"81", align 8
  store i64 %7, ptr addrspace(5) %"90", align 8
  %8 = load i64, ptr addrspace(5) %"89", align 8
  %9 = load i64, ptr addrspace(5) %"90", align 8
  %10 = icmp ult i64 %8, %9
  store i1 %10, ptr addrspace(5) %"92", align 1
  %11 = load i1, ptr addrspace(5) %"92", align 1
  %12 = xor i1 %11, true
  store i1 %12, ptr addrspace(5) %"92", align 1
  %13 = load i1, ptr addrspace(5) %"92", align 1
  br i1 %13, label %"51", label %"52"

"51":                                             ; preds = %"84"
  store i64 1, ptr addrspace(5) %"91", align 8
  br label %"52"

"52":                                             ; preds = %"51", %"84"
  %14 = load i1, ptr addrspace(5) %"92", align 1
  br i1 %14, label %"54", label %"53"

"53":                                             ; preds = %"52"
  store i64 2, ptr addrspace(5) %"91", align 8
  br label %"54"

"54":                                             ; preds = %"53", %"52"
  %15 = load i64, ptr addrspace(5) %"88", align 8
  %16 = load i64, ptr addrspace(5) %"91", align 8
  %"112" = inttoptr i64 %15 to ptr
  store i64 %16, ptr %"112", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
