; Function Attrs: denormal_fpenv(dynamic)
declare hidden i64 @__zluda_ptx_impl_bfi_b64(i64, i64, i32, i32) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_envreg(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @envreg(ptr addrspace(4) byref(i64) %"116", ptr addrspace(4) byref(i64) %"117") #1 {
  %"118" = alloca i32, align 4, addrspace(5)
  %"119" = alloca i32, align 4, addrspace(5)
  %"120" = alloca i32, align 4, addrspace(5)
  %"121" = alloca i32, align 4, addrspace(5)
  %"122" = alloca i32, align 4, addrspace(5)
  %"123" = alloca i32, align 4, addrspace(5)
  %"124" = alloca i32, align 4, addrspace(5)
  %"125" = alloca i64, align 8, addrspace(5)
  %"126" = alloca i64, align 8, addrspace(5)
  %"127" = alloca i64, align 8, addrspace(5)
  %"128" = alloca i64, align 8, addrspace(5)
  %"129" = alloca i64, align 8, addrspace(5)
  %"130" = alloca i1, align 1, addrspace(5)
  %"131" = alloca i1, align 1, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"114"

"114":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"117", align 8
  store i64 %2, ptr addrspace(5) %"129", align 8
  %"91" = call i32 @__zluda_ptx_impl_sreg_envreg(i8 1)
  store i32 %"91", ptr addrspace(5) %"118", align 4
  %"93" = call i32 @__zluda_ptx_impl_sreg_envreg(i8 2)
  store i32 %"93", ptr addrspace(5) %"119", align 4
  %"95" = call i32 @__zluda_ptx_impl_sreg_envreg(i8 0)
  store i32 %"95", ptr addrspace(5) %"120", align 4
  %"97" = call i32 @__zluda_ptx_impl_sreg_envreg(i8 3)
  store i32 %"97", ptr addrspace(5) %"121", align 4
  %3 = load i32, ptr addrspace(5) %"118", align 4
  %"137" = zext i32 %3 to i64
  store i64 %"137", ptr addrspace(5) %"125", align 8
  %4 = load i32, ptr addrspace(5) %"119", align 4
  %"139" = zext i32 %4 to i64
  store i64 %"139", ptr addrspace(5) %"126", align 8
  %5 = load i64, ptr addrspace(5) %"125", align 8
  %6 = load i64, ptr addrspace(5) %"126", align 8
  %"181" = call i64 @__zluda_ptx_impl_bfi_b64(i64 %5, i64 %6, i32 32, i32 32)
  store i64 %"181", ptr addrspace(5) %"127", align 8
  %7 = load i64, ptr addrspace(5) %"127", align 8
  %8 = icmp ne i64 %7, 0
  store i1 %8, ptr addrspace(5) %"130", align 1
  %9 = load i1, ptr addrspace(5) %"130", align 1
  %"146" = select i1 %9, i32 1, i32 0
  store i32 %"146", ptr addrspace(5) %"124", align 4
  %10 = load i64, ptr addrspace(5) %"129", align 8
  %11 = load i32, ptr addrspace(5) %"124", align 4
  %"184" = inttoptr i64 %10 to ptr
  store i32 %11, ptr %"184", align 4
  %12 = load i32, ptr addrspace(5) %"120", align 4
  %13 = load i32, ptr addrspace(5) %"121", align 4
  %"185" = or i32 %12, %13
  store i32 %"185", ptr addrspace(5) %"124", align 4
  %14 = load i64, ptr addrspace(5) %"129", align 8
  %"188" = inttoptr i64 %14 to ptr
  %"104" = getelementptr inbounds i8, ptr %"188", i64 4
  %15 = load i32, ptr addrspace(5) %"124", align 4
  store i32 %15, ptr %"104", align 4
  %16 = load i64, ptr addrspace(5) %"127", align 8
  %"155" = add i64 %16, 4
  store i64 %"155", ptr addrspace(5) %"128", align 8
  %17 = load i64, ptr addrspace(5) %"128", align 8
  %"189" = inttoptr i64 %17 to ptr
  %18 = atomicrmw add ptr %"189", i32 -2147483648 syncscope("agent-one-as") release, align 4
  store i32 %18, ptr addrspace(5) %"122", align 4
  br label %"45"

"45":                                             ; preds = %"45", %"114"
  %19 = load i64, ptr addrspace(5) %"128", align 8
  %"190" = inttoptr i64 %19 to ptr
  %20 = load atomic i32, ptr %"190" syncscope("agent-one-as") acquire, align 4
  store i32 %20, ptr addrspace(5) %"123", align 4
  %21 = load i32, ptr addrspace(5) %"123", align 4
  %22 = load i32, ptr addrspace(5) %"122", align 4
  %"191" = xor i32 %21, %22
  store i32 %"191", ptr addrspace(5) %"124", align 4
  %23 = load i32, ptr addrspace(5) %"124", align 4
  %24 = icmp sgt i32 %23, -1
  store i1 %24, ptr addrspace(5) %"131", align 1
  %25 = load i1, ptr addrspace(5) %"131", align 1
  br i1 %25, label %"45", label %"62"

"62":                                             ; preds = %"45"
  %26 = load i64, ptr addrspace(5) %"129", align 8
  %"195" = inttoptr i64 %26 to ptr
  %"109" = getelementptr inbounds i8, ptr %"195", i64 8
  %27 = load i32, ptr addrspace(5) %"123", align 4
  store i32 %27, ptr %"109", align 4
  %28 = load i64, ptr addrspace(5) %"128", align 8
  %"196" = inttoptr i64 %28 to ptr
  %29 = atomicrmw add ptr %"196", i32 -2147483648 syncscope("agent-one-as") release, align 4
  store i32 %29, ptr addrspace(5) %"122", align 4
  br label %"46"

"46":                                             ; preds = %"46", %"62"
  %30 = load i64, ptr addrspace(5) %"128", align 8
  %"197" = inttoptr i64 %30 to ptr
  %31 = load atomic i32, ptr %"197" syncscope("agent-one-as") acquire, align 4
  store i32 %31, ptr addrspace(5) %"123", align 4
  %32 = load i32, ptr addrspace(5) %"123", align 4
  %33 = load i32, ptr addrspace(5) %"122", align 4
  %"198" = xor i32 %32, %33
  store i32 %"198", ptr addrspace(5) %"124", align 4
  %34 = load i32, ptr addrspace(5) %"124", align 4
  %35 = icmp sgt i32 %34, -1
  store i1 %35, ptr addrspace(5) %"131", align 1
  %36 = load i1, ptr addrspace(5) %"131", align 1
  br i1 %36, label %"46", label %"64"

"64":                                             ; preds = %"46"
  %37 = load i64, ptr addrspace(5) %"129", align 8
  %"202" = inttoptr i64 %37 to ptr
  %"113" = getelementptr inbounds i8, ptr %"202", i64 12
  %38 = load i32, ptr addrspace(5) %"123", align 4
  store i32 %38, ptr %"113", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
