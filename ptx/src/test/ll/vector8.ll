; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector8(ptr addrspace(4) byref(i64) %"83", ptr addrspace(4) byref(i64) %"84") #0 {
  %"85" = alloca i64, align 8, addrspace(5)
  %"86" = alloca i64, align 8, addrspace(5)
  %"87" = alloca i32, align 4, addrspace(5)
  %"88" = alloca i32, align 4, addrspace(5)
  %"89" = alloca i32, align 4, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  %"95" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"82"

"82":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"83", align 8
  store i64 %2, ptr addrspace(5) %"85", align 8
  %3 = load i64, ptr addrspace(4) %"84", align 8
  store i64 %3, ptr addrspace(5) %"86", align 8
  %4 = load i64, ptr addrspace(5) %"85", align 8
  %"111" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load <8 x i32>, ptr addrspace(1) %"111", align 32
  %"99" = extractelement <8 x i32> %5, i8 0
  %"100" = extractelement <8 x i32> %5, i8 1
  %"101" = extractelement <8 x i32> %5, i8 2
  %"102" = extractelement <8 x i32> %5, i8 3
  %"103" = extractelement <8 x i32> %5, i8 4
  %"104" = extractelement <8 x i32> %5, i8 5
  %"105" = extractelement <8 x i32> %5, i8 6
  %"106" = extractelement <8 x i32> %5, i8 7
  store i32 %"99", ptr addrspace(5) %"87", align 4
  store i32 %"100", ptr addrspace(5) %"88", align 4
  store i32 %"101", ptr addrspace(5) %"89", align 4
  store i32 %"102", ptr addrspace(5) %"90", align 4
  store i32 %"103", ptr addrspace(5) %"91", align 4
  store i32 %"104", ptr addrspace(5) %"92", align 4
  store i32 %"105", ptr addrspace(5) %"93", align 4
  store i32 %"106", ptr addrspace(5) %"94", align 4
  %6 = load i32, ptr addrspace(5) %"94", align 4
  store i32 %6, ptr addrspace(5) %"95", align 4
  %7 = load i64, ptr addrspace(5) %"86", align 8
  %8 = load i32, ptr addrspace(5) %"95", align 4
  %"114" = inttoptr i64 %7 to ptr
  store i32 %8, ptr %"114", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
