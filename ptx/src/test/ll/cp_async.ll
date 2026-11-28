@from = addrspace(1) externally_initialized global [4 x i32] [i32 1, i32 2, i32 3, i32 4]
@to = external addrspace(3) global [4 x i32]

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @cp_async(ptr addrspace(4) byref(i64) %"92", ptr addrspace(4) byref(i64) %"93") #0 {
  %"94" = alloca i64, align 8, addrspace(5)
  %"95" = alloca i64, align 8, addrspace(5)
  %"96" = alloca i32, align 4, addrspace(5)
  %"97" = alloca i32, align 4, addrspace(5)
  %"98" = alloca i32, align 4, addrspace(5)
  %"99" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"91"

"91":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"92", align 8
  store i64 %2, ptr addrspace(5) %"94", align 8
  %3 = load i64, ptr addrspace(4) %"93", align 8
  store i64 %3, ptr addrspace(5) %"95", align 8
  %4 = load i96, ptr addrspace(1) @from, align 16
  %5 = zext i96 %4 to i128
  store i128 %5, ptr addrspace(3) @to, align 16
  %6 = load i32, ptr addrspacecast (ptr addrspace(3) @to to ptr), align 4
  store i32 %6, ptr addrspace(5) %"96", align 4
  %7 = load i32, ptr getelementptr inbounds (i8, ptr addrspacecast (ptr addrspace(3) @to to ptr), i64 4), align 4
  store i32 %7, ptr addrspace(5) %"97", align 4
  %8 = load i32, ptr getelementptr inbounds (i8, ptr addrspacecast (ptr addrspace(3) @to to ptr), i64 8), align 4
  store i32 %8, ptr addrspace(5) %"98", align 4
  %9 = load i32, ptr getelementptr inbounds (i8, ptr addrspacecast (ptr addrspace(3) @to to ptr), i64 12), align 4
  store i32 %9, ptr addrspace(5) %"99", align 4
  %10 = load i64, ptr addrspace(5) %"95", align 8
  %11 = load i32, ptr addrspace(5) %"96", align 4
  %"120" = inttoptr i64 %10 to ptr
  store i32 %11, ptr %"120", align 4
  %12 = load i64, ptr addrspace(5) %"95", align 8
  %"121" = inttoptr i64 %12 to ptr
  %"86" = getelementptr inbounds i8, ptr %"121", i64 4
  %13 = load i32, ptr addrspace(5) %"97", align 4
  store i32 %13, ptr %"86", align 4
  %14 = load i64, ptr addrspace(5) %"95", align 8
  %"122" = inttoptr i64 %14 to ptr
  %"88" = getelementptr inbounds i8, ptr %"122", i64 8
  %15 = load i32, ptr addrspace(5) %"98", align 4
  store i32 %15, ptr %"88", align 4
  %16 = load i64, ptr addrspace(5) %"95", align 8
  %"123" = inttoptr i64 %16 to ptr
  %"90" = getelementptr inbounds i8, ptr %"123", i64 12
  %17 = load i32, ptr addrspace(5) %"99", align 4
  store i32 %17, ptr %"90", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
