; Function Attrs: denormal_fpenv(dynamic)
declare hidden [4 x i32] @foobar(i64) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @extern_func(ptr addrspace(4) byref(i64) %"88", ptr addrspace(4) byref(i64) %"89") #1 {
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i64, align 8, addrspace(5)
  %"92" = alloca i64, align 8, addrspace(5)
  %"93" = alloca i64, align 8, addrspace(5)
  %"98" = alloca i64, align 8, addrspace(5)
  %"101" = alloca [4 x i32], align 16, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"85"

"85":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"88", align 8
  store i64 %2, ptr addrspace(5) %"90", align 8
  %3 = load i64, ptr addrspace(4) %"89", align 8
  store i64 %3, ptr addrspace(5) %"91", align 8
  %4 = load i64, ptr addrspace(5) %"90", align 8
  %"105" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"105", align 8
  store i64 %5, ptr addrspace(5) %"92", align 8
  %"99" = getelementptr inbounds i8, ptr addrspace(5) %"98", i64 0
  %6 = load i64, ptr addrspace(5) %"92", align 8
  store i64 %6, ptr addrspace(5) %"99", align 8
  %7 = load i64, ptr addrspace(5) %"98", align 8
  %"84" = call [4 x i32] @foobar(i64 %7)
  br label %"86"

"86":                                             ; preds = %"85"
  store [4 x i32] %"84", ptr addrspace(5) %"101", align 4
  %8 = load i64, ptr addrspace(5) %"101", align 8
  store i64 %8, ptr addrspace(5) %"93", align 8
  %9 = load i64, ptr addrspace(5) %"91", align 8
  %10 = load i64, ptr addrspace(5) %"93", align 8
  %"108" = inttoptr i64 %9 to ptr
  store i64 %10, ptr %"108", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
