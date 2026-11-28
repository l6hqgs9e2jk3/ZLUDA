@x = addrspace(4) externally_initialized global i64 1
@y = addrspace(4) externally_initialized global [4 x i64] [i64 4, i64 5, i64 6, i64 0]
@constparams = addrspace(4) externally_initialized global [2 x i64] [i64 ptrtoint (ptr addrspace(4) @x to i64), i64 ptrtoint (ptr addrspace(4) @y to i64)]

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @const_ident(ptr addrspace(4) byref(i64) %"90", ptr addrspace(4) byref(i64) %"91") #0 {
  %"92" = alloca i64, align 8, addrspace(5)
  %"93" = alloca i64, align 8, addrspace(5)
  %"94" = alloca i64, align 8, addrspace(5)
  %"95" = alloca i64, align 8, addrspace(5)
  %"96" = alloca i64, align 8, addrspace(5)
  %"97" = alloca i64, align 8, addrspace(5)
  %"98" = alloca i64, align 8, addrspace(5)
  %"99" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"89"

"89":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"90", align 8
  store i64 %2, ptr addrspace(5) %"92", align 8
  %3 = load i64, ptr addrspace(4) %"91", align 8
  store i64 %3, ptr addrspace(5) %"93", align 8
  store i64 ptrtoint (ptr addrspace(4) @x to i64), ptr addrspace(5) %"94", align 8
  store i64 ptrtoint (ptr addrspace(4) @y to i64), ptr addrspace(5) %"95", align 8
  %4 = load i64, ptr addrspace(4) @constparams, align 8
  store i64 %4, ptr addrspace(5) %"96", align 8
  %5 = load i64, ptr addrspace(4) getelementptr inbounds (i8, ptr addrspace(4) @constparams, i64 8), align 8
  store i64 %5, ptr addrspace(5) %"97", align 8
  %6 = load i64, ptr addrspace(5) %"94", align 8
  %7 = load i64, ptr addrspace(5) %"96", align 8
  %"106" = xor i64 %6, %7
  store i64 %"106", ptr addrspace(5) %"98", align 8
  %8 = load i64, ptr addrspace(5) %"95", align 8
  %9 = load i64, ptr addrspace(5) %"97", align 8
  %"109" = xor i64 %8, %9
  store i64 %"109", ptr addrspace(5) %"99", align 8
  %10 = load i64, ptr addrspace(5) %"93", align 8
  %11 = load i64, ptr addrspace(5) %"98", align 8
  %"126" = inttoptr i64 %10 to ptr
  store i64 %11, ptr %"126", align 8
  %12 = load i64, ptr addrspace(5) %"93", align 8
  %"128" = inttoptr i64 %12 to ptr
  %"86" = getelementptr inbounds i8, ptr %"128", i64 8
  %13 = load i64, ptr addrspace(5) %"99", align 8
  store i64 %13, ptr %"86", align 8
  %14 = load i64, ptr addrspace(5) %"93", align 8
  %"130" = inttoptr i64 %14 to ptr
  %"88" = getelementptr inbounds i8, ptr %"130", i64 8
  %15 = load i64, ptr addrspace(5) %"99", align 8
  store i64 %15, ptr %"88", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
