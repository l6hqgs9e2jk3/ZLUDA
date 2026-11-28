@shared_ex = external addrspace(3) global [0 x i32]
@shared_mod = external addrspace(3) global [4 x i32]

; Function Attrs: denormal_fpenv(dynamic)
define hidden i64 @add() #0 {
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i64, align 8, addrspace(5)
  %"92" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"85"

"85":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(3) @shared_mod, align 8
  store i64 %2, ptr addrspace(5) %"91", align 8
  %3 = load i64, ptr addrspace(3) @shared_ex, align 8
  store i64 %3, ptr addrspace(5) %"92", align 8
  %4 = load i64, ptr addrspace(5) %"92", align 8
  %5 = load i64, ptr addrspace(5) %"91", align 8
  %"119" = add i64 %4, %5
  store i64 %"119", ptr addrspace(5) %"90", align 8
  %6 = load i64, ptr addrspace(5) %"90", align 8
  ret i64 %6
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(dynamic)
define hidden i64 @set_shared_temp1(i64 %"50") #0 {
  %"98" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"86"

"86":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  store i64 %"50", ptr addrspace(3) @shared_ex, align 8
  %"99" = call i64 @add()
  store i64 %"99", ptr addrspace(5) %"98", align 8
  br label %"87"

"87":                                             ; preds = %"86"
  %2 = load i64, ptr addrspace(5) %"98", align 8
  ret i64 %2
}

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @shared_unify_extern(ptr addrspace(4) byref(i64) %"100", ptr addrspace(4) byref(i64) %"101") #2 {
  %"102" = alloca i64, align 8, addrspace(5)
  %"103" = alloca i64, align 8, addrspace(5)
  %"104" = alloca i64, align 8, addrspace(5)
  %"105" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"88"

"88":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"100", align 8
  store i64 %2, ptr addrspace(5) %"102", align 8
  %3 = load i64, ptr addrspace(4) %"101", align 8
  store i64 %3, ptr addrspace(5) %"103", align 8
  %4 = load i64, ptr addrspace(5) %"102", align 8
  %"122" = inttoptr i64 %4 to ptr addrspace(1)
  %5 = load i64, ptr addrspace(1) %"122", align 8
  store i64 %5, ptr addrspace(5) %"104", align 8
  %6 = load i64, ptr addrspace(5) %"102", align 8
  %"123" = inttoptr i64 %6 to ptr addrspace(1)
  %"84" = getelementptr inbounds i8, ptr addrspace(1) %"123", i64 8
  %7 = load i64, ptr addrspace(1) %"84", align 8
  store i64 %7, ptr addrspace(5) %"105", align 8
  %8 = load i64, ptr addrspace(5) %"105", align 8
  store i64 %8, ptr addrspace(3) @shared_mod, align 8
  %9 = load i64, ptr addrspace(5) %"104", align 8
  %"125" = call i64 @set_shared_temp1(i64 %9)
  store i64 %"125", ptr addrspace(5) %"105", align 8
  br label %"89"

"89":                                             ; preds = %"88"
  %10 = load i64, ptr addrspace(5) %"103", align 8
  %11 = load i64, ptr addrspace(5) %"105", align 8
  %"127" = inttoptr i64 %10 to ptr
  store i64 %11, ptr %"127", align 8
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
