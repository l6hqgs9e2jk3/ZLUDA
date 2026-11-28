@constparams = addrspace(4) externally_initialized global [4 x i16] [i16 10, i16 20, i16 30, i16 40], align 8

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @const(ptr addrspace(4) byref(i64) %"90", ptr addrspace(4) byref(i64) %"91") #0 {
  %"92" = alloca i64, align 8, addrspace(5)
  %"93" = alloca i64, align 8, addrspace(5)
  %"94" = alloca i16, align 2, addrspace(5)
  %"95" = alloca i16, align 2, addrspace(5)
  %"96" = alloca i16, align 2, addrspace(5)
  %"97" = alloca i16, align 2, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"89"

"89":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"90", align 8
  store i64 %2, ptr addrspace(5) %"92", align 8
  %3 = load i64, ptr addrspace(4) %"91", align 8
  store i64 %3, ptr addrspace(5) %"93", align 8
  %4 = load i16, ptr addrspace(4) @constparams, align 2
  store i16 %4, ptr addrspace(5) %"94", align 2
  %5 = load i16, ptr addrspace(4) getelementptr inbounds (i8, ptr addrspace(4) @constparams, i64 2), align 2
  store i16 %5, ptr addrspace(5) %"95", align 2
  %6 = load i16, ptr addrspace(4) getelementptr inbounds (i8, ptr addrspace(4) @constparams, i64 4), align 2
  store i16 %6, ptr addrspace(5) %"96", align 2
  %7 = load i16, ptr addrspace(4) getelementptr inbounds (i8, ptr addrspace(4) @constparams, i64 6), align 2
  store i16 %7, ptr addrspace(5) %"97", align 2
  %8 = load i64, ptr addrspace(5) %"93", align 8
  %9 = load i16, ptr addrspace(5) %"94", align 2
  %"116" = inttoptr i64 %8 to ptr
  store i16 %9, ptr %"116", align 2
  %10 = load i64, ptr addrspace(5) %"93", align 8
  %"118" = inttoptr i64 %10 to ptr
  %"84" = getelementptr inbounds i8, ptr %"118", i64 2
  %11 = load i16, ptr addrspace(5) %"95", align 2
  store i16 %11, ptr %"84", align 2
  %12 = load i64, ptr addrspace(5) %"93", align 8
  %"120" = inttoptr i64 %12 to ptr
  %"86" = getelementptr inbounds i8, ptr %"120", i64 4
  %13 = load i16, ptr addrspace(5) %"96", align 2
  store i16 %13, ptr %"86", align 2
  %14 = load i64, ptr addrspace(5) %"93", align 8
  %"122" = inttoptr i64 %14 to ptr
  %"88" = getelementptr inbounds i8, ptr %"122", i64 6
  %15 = load i16, ptr addrspace(5) %"97", align 2
  store i16 %15, ptr %"88", align 2
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
