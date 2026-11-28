; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @setp_bool_and(ptr addrspace(4) byref(i64) %"86", ptr addrspace(4) byref(i64) %"87") #0 {
  %"88" = alloca i64, align 8, addrspace(5)
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i32, align 4, addrspace(5)
  %"91" = alloca i32, align 4, addrspace(5)
  %"92" = alloca i32, align 4, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i1, align 1, addrspace(5)
  %"95" = alloca i1, align 1, addrspace(5)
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
  %"114" = inttoptr i64 %4 to ptr
  %5 = load i32, ptr %"114", align 4
  store i32 %5, ptr addrspace(5) %"90", align 4
  %6 = load i64, ptr addrspace(5) %"88", align 8
  %"115" = inttoptr i64 %6 to ptr
  %"79" = getelementptr inbounds i8, ptr %"115", i64 4
  %7 = load i32, ptr %"79", align 4
  store i32 %7, ptr addrspace(5) %"91", align 4
  %8 = load i64, ptr addrspace(5) %"88", align 8
  %"116" = inttoptr i64 %8 to ptr
  %"81" = getelementptr inbounds i8, ptr %"116", i64 8
  %9 = load i32, ptr %"81", align 4
  store i32 %9, ptr addrspace(5) %"92", align 4
  %10 = load i32, ptr addrspace(5) %"92", align 4
  %11 = icmp ne i32 %10, 0
  store i1 %11, ptr addrspace(5) %"95", align 1
  %12 = load i32, ptr addrspace(5) %"90", align 4
  %13 = load i32, ptr addrspace(5) %"91", align 4
  %14 = load i1, ptr addrspace(5) %"95", align 1
  %15 = icmp ult i32 %12, %13
  %16 = xor i1 %14, true
  %17 = and i1 %15, %16
  store i1 %17, ptr addrspace(5) %"94", align 1
  %18 = load i1, ptr addrspace(5) %"94", align 1
  %"110" = select i1 %18, i32 1, i32 0
  store i32 %"110", ptr addrspace(5) %"93", align 4
  %19 = load i64, ptr addrspace(5) %"89", align 8
  %20 = load i32, ptr addrspace(5) %"93", align 4
  %"117" = inttoptr i64 %19 to ptr
  store i32 %20, ptr %"117", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
