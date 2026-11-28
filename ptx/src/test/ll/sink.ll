; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @sink(ptr addrspace(4) byref(i64) %"86", ptr addrspace(4) byref(i64) %"87") #0 {
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"85"

"85":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"86", align 8
  store i64 %2, ptr addrspace(5) %"88", align 8
  %3 = load i64, ptr addrspace(4) %"87", align 8
  store i64 %3, ptr addrspace(5) %"89", align 8
  %4 = load i64, ptr addrspace(5) %"88", align 8
  %"112" = inttoptr i64 %4 to ptr
  %5 = load i64, ptr %"112", align 8
  store i64 %5, ptr addrspace(5) %"90", align 8
  %6 = load i64, ptr addrspace(5) %"90", align 8
  %"76" = bitcast i64 %6 to <2 x i32>
  %7 = load i64, ptr addrspace(5) %"90", align 8
  %"77" = bitcast i64 %7 to <2 x i32>
  %"115" = extractelement <2 x i32> %"77", i8 0
  store i32 %"115", ptr addrspace(5) %"91", align 4
  %8 = load i64, ptr addrspace(5) %"90", align 8
  %"78" = bitcast i64 %8 to <2 x i32>
  %"117" = extractelement <2 x i32> %"78", i8 1
  store i32 %"117", ptr addrspace(5) %"92", align 4
  %9 = load i64, ptr addrspace(5) %"88", align 8
  %"118" = inttoptr i64 %9 to ptr
  %10 = load <4 x i32>, ptr %"118", align 16
  %"104" = extractelement <4 x i32> %10, i8 2
  store i32 %"104", ptr addrspace(5) %"93", align 4
  %11 = load i64, ptr addrspace(5) %"88", align 8
  %"119" = inttoptr i64 %11 to ptr
  %12 = load <4 x i32>, ptr %"119", align 16
  %13 = load i64, ptr addrspace(5) %"89", align 8
  %14 = load i32, ptr addrspace(5) %"92", align 4
  %"120" = inttoptr i64 %13 to ptr
  store i32 %14, ptr %"120", align 4
  %15 = load i64, ptr addrspace(5) %"89", align 8
  %"121" = inttoptr i64 %15 to ptr
  %"82" = getelementptr inbounds i8, ptr %"121", i64 4
  %16 = load i32, ptr addrspace(5) %"91", align 4
  store i32 %16, ptr %"82", align 4
  %17 = load i64, ptr addrspace(5) %"89", align 8
  %"122" = inttoptr i64 %17 to ptr
  %"84" = getelementptr inbounds i8, ptr %"122", i64 8
  %18 = load i32, ptr addrspace(5) %"93", align 4
  store i32 %18, ptr %"84", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
