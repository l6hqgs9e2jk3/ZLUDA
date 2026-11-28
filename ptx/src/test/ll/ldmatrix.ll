@values_g = addrspace(1) externally_initialized global [64 x i32] [i32 340, i32 122, i32 527, i32 693, i32 958, i32 394, i32 668, i32 432, i32 646, i32 354, i32 761, i32 449, i32 252, i32 778, i32 218, i32 800, i32 656, i32 493, i32 659, i32 787, i32 672, i32 203, i32 343, i32 845, i32 318, i32 286, i32 206, i32 253, i32 194, i32 489, i32 29, i32 323, i32 7, i32 619, i32 998, i32 930, i32 773, i32 749, i32 172, i32 465, i32 937, i32 96, i32 88, i32 621, i32 909, i32 298, i32 283, i32 286, i32 779, i32 290, i32 429, i32 930, i32 25, i32 687, i32 423, i32 200, i32 918, i32 10, i32 515, i32 248, i32 158, i32 911, i32 270, i32 459]
@values_s = external addrspace(3) global [64 x i32], align 16

; Function Attrs: denormal_fpenv(dynamic)
declare hidden <2 x i32> @__zluda_ptx_impl_ldmatrix_m8n8_x2_b16(ptr addrspace(3)) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @ldmatrix(ptr addrspace(4) byref(i64) %"95") #1 {
  %"96" = alloca i64, align 8, addrspace(5)
  %"97" = alloca i32, align 4, addrspace(5)
  %"98" = alloca i64, align 8, addrspace(5)
  %"99" = alloca i64, align 8, addrspace(5)
  %"100" = alloca i32, align 4, addrspace(5)
  %"101" = alloca i64, align 8, addrspace(5)
  %"102" = alloca i32, align 4, addrspace(5)
  %"103" = alloca i32, align 4, addrspace(5)
  %"104" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"93"

"93":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"95", align 8
  store i64 %2, ptr addrspace(5) %"96", align 8
  %"81" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"81", ptr addrspace(5) %"97", align 4
  %3 = load i32, ptr addrspace(5) %"97", align 4
  %"107" = zext i32 %3 to i64
  store i64 %"107", ptr addrspace(5) %"98", align 8
  store i64 ptrtoint (ptr addrspace(1) @values_g to i64), ptr addrspace(5) %"99", align 8
  %4 = load i64, ptr addrspace(5) %"98", align 8
  %5 = load i64, ptr addrspace(5) %"99", align 8
  %6 = mul i64 %4, 4
  %"110" = add i64 %6, %5
  store i64 %"110", ptr addrspace(5) %"99", align 8
  %7 = load i64, ptr addrspace(5) %"99", align 8
  %"146" = inttoptr i64 %7 to ptr addrspace(1)
  %8 = load i32, ptr addrspace(1) %"146", align 4
  store i32 %8, ptr addrspace(5) %"102", align 4
  store i32 ptrtoint (ptr addrspace(3) @values_s to i32), ptr addrspace(5) %"100", align 4
  %9 = load i32, ptr addrspace(5) %"97", align 4
  %10 = load i32, ptr addrspace(5) %"100", align 4
  %11 = mul i32 %9, 4
  %"148" = add i32 %11, %10
  store i32 %"148", ptr addrspace(5) %"100", align 4
  %12 = load i32, ptr addrspace(5) %"100", align 4
  %13 = load i32, ptr addrspace(5) %"102", align 4
  %"150" = inttoptr i32 %12 to ptr addrspace(3)
  store i32 %13, ptr addrspace(3) %"150", align 4
  %14 = load i64, ptr addrspace(5) %"99", align 8
  %"152" = inttoptr i64 %14 to ptr addrspace(1)
  %"85" = getelementptr inbounds i8, ptr addrspace(1) %"152", i64 128
  %15 = load i32, ptr addrspace(1) %"85", align 4
  store i32 %15, ptr addrspace(5) %"102", align 4
  %16 = load i32, ptr addrspace(5) %"100", align 4
  %"154" = inttoptr i32 %16 to ptr addrspace(3)
  %"87" = getelementptr inbounds i8, ptr addrspace(3) %"154", i64 128
  %17 = load i32, ptr addrspace(5) %"102", align 4
  store i32 %17, ptr addrspace(3) %"87", align 4
  store i64 ptrtoint (ptr addrspace(3) @values_s to i64), ptr addrspace(5) %"101", align 8
  %18 = load i64, ptr addrspace(5) %"101", align 8
  %19 = inttoptr i64 %18 to ptr addrspace(3)
  %20 = addrspacecast ptr addrspace(3) %19 to ptr
  %"126" = ptrtoint ptr %20 to i64
  store i64 %"126", ptr addrspace(5) %"101", align 8
  %21 = load i64, ptr addrspace(5) %"98", align 8
  %22 = load i64, ptr addrspace(5) %"101", align 8
  %23 = mul i64 %21, 16
  %"157" = add i64 %23, %22
  store i64 %"157", ptr addrspace(5) %"101", align 8
  %24 = load i64, ptr addrspace(5) %"101", align 8
  %"159" = inttoptr i64 %24 to ptr addrspace(3)
  %"89" = call <2 x i32> @__zluda_ptx_impl_ldmatrix_m8n8_x2_b16(ptr addrspace(3) %"159")
  %"160" = extractelement <2 x i32> %"89", i8 0
  %"161" = extractelement <2 x i32> %"89", i8 1
  store i32 %"160", ptr addrspace(5) %"103", align 4
  store i32 %"161", ptr addrspace(5) %"104", align 4
  %25 = load i64, ptr addrspace(5) %"98", align 8
  %26 = load i64, ptr addrspace(5) %"96", align 8
  %27 = mul i64 %25, 8
  %"134" = add i64 %27, %26
  store i64 %"134", ptr addrspace(5) %"96", align 8
  %28 = load i64, ptr addrspace(5) %"96", align 8
  %29 = load i32, ptr addrspace(5) %"103", align 4
  %"162" = inttoptr i64 %28 to ptr
  store i32 %29, ptr %"162", align 4
  %30 = load i64, ptr addrspace(5) %"96", align 8
  %"163" = inttoptr i64 %30 to ptr
  %"92" = getelementptr inbounds i8, ptr %"163", i64 4
  %31 = load i32, ptr addrspace(5) %"104", align 4
  store i32 %31, ptr %"92", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
