; Function Attrs: denormal_fpenv(dynamic)
declare hidden i1 @__zluda_ptx_impl_bar_red_and_pred(i32, i1, i1) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i1 @__zluda_ptx_impl_bar_red_or_pred(i32, i1, i1) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @bar_red_and_pred(ptr addrspace(4) byref(i64) %"116", ptr addrspace(4) byref(i64) %"117") #1 {
  %"118" = alloca i64, align 8, addrspace(5)
  %"119" = alloca i64, align 8, addrspace(5)
  %"120" = alloca i32, align 4, addrspace(5)
  %"121" = alloca i32, align 4, addrspace(5)
  %"122" = alloca i1, align 1, addrspace(5)
  %"123" = alloca i1, align 1, addrspace(5)
  %"124" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"114"

"114":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"117", align 8
  store i64 %2, ptr addrspace(5) %"118", align 8
  %"88" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"88", ptr addrspace(5) %"120", align 4
  %3 = load i32, ptr addrspace(5) %"120", align 4
  %"127" = urem i32 %3, 2
  store i32 %"127", ptr addrspace(5) %"121", align 4
  %4 = load i32, ptr addrspace(5) %"121", align 4
  %5 = icmp eq i32 %4, 0
  store i1 %5, ptr addrspace(5) %"123", align 1
  store i32 0, ptr addrspace(5) %"124", align 4
  %6 = load i1, ptr addrspace(5) %"123", align 1
  %"132" = call i1 @__zluda_ptx_impl_bar_red_and_pred(i32 1, i1 %6, i1 false)
  store i1 %"132", ptr addrspace(5) %"122", align 1
  %7 = load i1, ptr addrspace(5) %"122", align 1
  br i1 %7, label %"52", label %"53"

"52":                                             ; preds = %"114"
  %8 = load i32, ptr addrspace(5) %"124", align 4
  %"135" = add i32 %8, 1
  store i32 %"135", ptr addrspace(5) %"124", align 4
  br label %"53"

"53":                                             ; preds = %"52", %"114"
  %9 = load i1, ptr addrspace(5) %"123", align 1
  %"137" = call i1 @__zluda_ptx_impl_bar_red_or_pred(i32 1, i1 %9, i1 false)
  store i1 %"137", ptr addrspace(5) %"122", align 1
  %10 = load i1, ptr addrspace(5) %"122", align 1
  br i1 %10, label %"54", label %"55"

"54":                                             ; preds = %"53"
  %11 = load i32, ptr addrspace(5) %"124", align 4
  %"140" = add i32 %11, 1
  store i32 %"140", ptr addrspace(5) %"124", align 4
  br label %"55"

"55":                                             ; preds = %"54", %"53"
  store i1 true, ptr addrspace(5) %"123", align 1
  %12 = load i1, ptr addrspace(5) %"123", align 1
  %"143" = call i1 @__zluda_ptx_impl_bar_red_and_pred(i32 1, i1 %12, i1 false)
  store i1 %"143", ptr addrspace(5) %"122", align 1
  %13 = load i1, ptr addrspace(5) %"122", align 1
  br i1 %13, label %"56", label %"57"

"56":                                             ; preds = %"55"
  %14 = load i32, ptr addrspace(5) %"124", align 4
  %"146" = add i32 %14, 1
  store i32 %"146", ptr addrspace(5) %"124", align 4
  br label %"57"

"57":                                             ; preds = %"56", %"55"
  store i1 false, ptr addrspace(5) %"123", align 1
  %15 = load i1, ptr addrspace(5) %"123", align 1
  %"149" = call i1 @__zluda_ptx_impl_bar_red_or_pred(i32 1, i1 %15, i1 false)
  store i1 %"149", ptr addrspace(5) %"122", align 1
  %16 = load i1, ptr addrspace(5) %"122", align 1
  br i1 %16, label %"58", label %"59"

"58":                                             ; preds = %"57"
  %17 = load i32, ptr addrspace(5) %"124", align 4
  %"152" = add i32 %17, 1
  store i32 %"152", ptr addrspace(5) %"124", align 4
  br label %"59"

"59":                                             ; preds = %"58", %"57"
  store i1 true, ptr addrspace(5) %"123", align 1
  %18 = load i1, ptr addrspace(5) %"123", align 1
  %"155" = call i1 @__zluda_ptx_impl_bar_red_and_pred(i32 1, i1 %18, i1 true)
  store i1 %"155", ptr addrspace(5) %"122", align 1
  %19 = load i1, ptr addrspace(5) %"122", align 1
  br i1 %19, label %"60", label %"61"

"60":                                             ; preds = %"59"
  %20 = load i32, ptr addrspace(5) %"124", align 4
  %"158" = add i32 %20, 1
  store i32 %"158", ptr addrspace(5) %"124", align 4
  br label %"61"

"61":                                             ; preds = %"60", %"59"
  %21 = load i32, ptr addrspace(5) %"120", align 4
  %"160" = zext i32 %21 to i64
  store i64 %"160", ptr addrspace(5) %"119", align 8
  %22 = load i64, ptr addrspace(5) %"119", align 8
  %"162" = mul i64 %22, 4
  store i64 %"162", ptr addrspace(5) %"119", align 8
  %23 = load i64, ptr addrspace(5) %"118", align 8
  %24 = load i64, ptr addrspace(5) %"119", align 8
  %"164" = add i64 %23, %24
  store i64 %"164", ptr addrspace(5) %"118", align 8
  %25 = load i64, ptr addrspace(5) %"118", align 8
  %26 = load i32, ptr addrspace(5) %"124", align 4
  %"169" = inttoptr i64 %25 to ptr
  store i32 %26, ptr %"169", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
