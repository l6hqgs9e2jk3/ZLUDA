; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @set_f16(ptr addrspace(4) byref(i64) %"87", ptr addrspace(4) byref(i64) %"88") #0 {
  %"89" = alloca i64, align 8, addrspace(5)
  %"90" = alloca i64, align 8, addrspace(5)
  %"91" = alloca i16, align 2, addrspace(5)
  %"92" = alloca i16, align 2, addrspace(5)
  %"93" = alloca i32, align 4, addrspace(5)
  %"94" = alloca i32, align 4, addrspace(5)
  %"95" = alloca i32, align 4, addrspace(5)
  %"96" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"86"

"86":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"87", align 8
  store i64 %2, ptr addrspace(5) %"89", align 8
  %3 = load i64, ptr addrspace(4) %"88", align 8
  store i64 %3, ptr addrspace(5) %"90", align 8
  %4 = load i64, ptr addrspace(5) %"89", align 8
  %"117" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"117", align 2
  store i16 %5, ptr addrspace(5) %"91", align 2
  %6 = load i64, ptr addrspace(5) %"89", align 8
  %"118" = inttoptr i64 %6 to ptr
  %"79" = getelementptr inbounds i8, ptr %"118", i64 2
  %7 = load i16, ptr %"79", align 2
  store i16 %7, ptr addrspace(5) %"92", align 2
  %8 = load i64, ptr addrspace(5) %"89", align 8
  %"119" = inttoptr i64 %8 to ptr
  %"81" = getelementptr inbounds i8, ptr %"119", i64 4
  %9 = load i32, ptr %"81", align 4
  store i32 %9, ptr addrspace(5) %"93", align 4
  %10 = load i64, ptr addrspace(5) %"89", align 8
  %"120" = inttoptr i64 %10 to ptr
  %"83" = getelementptr inbounds i8, ptr %"120", i64 8
  %11 = load i32, ptr %"83", align 4
  store i32 %11, ptr addrspace(5) %"94", align 4
  %12 = load i16, ptr addrspace(5) %"91", align 2
  %13 = load i16, ptr addrspace(5) %"92", align 2
  %"122" = bitcast i16 %12 to half
  %"123" = bitcast i16 %13 to half
  %14 = fcmp ugt half %"122", %"123"
  %15 = select i1 %14, i32 -1, i32 0
  store i32 %15, ptr addrspace(5) %"95", align 4
  %16 = load i32, ptr addrspace(5) %"93", align 4
  %17 = load i32, ptr addrspace(5) %"94", align 4
  %"125" = bitcast i32 %16 to <2 x half>
  %"126" = bitcast i32 %17 to <2 x half>
  %18 = extractelement <2 x half> %"125", i8 0
  %19 = extractelement <2 x half> %"125", i8 1
  %20 = extractelement <2 x half> %"126", i8 0
  %21 = extractelement <2 x half> %"126", i8 1
  %22 = fcmp ugt half %18, %20
  %23 = fcmp ugt half %19, %21
  %24 = select i1 %22, i16 -1, i16 0
  %25 = select i1 %23, i16 -1, i16 0
  %26 = insertelement <2 x i16> poison, i16 %24, i8 0
  %27 = insertelement <2 x i16> %26, i16 %25, i8 1
  %28 = bitcast <2 x i16> %27 to i32
  store i32 %28, ptr addrspace(5) %"96", align 4
  %29 = load i64, ptr addrspace(5) %"90", align 8
  %30 = load i32, ptr addrspace(5) %"95", align 4
  %"127" = inttoptr i64 %29 to ptr
  store i32 %30, ptr %"127", align 4
  %31 = load i64, ptr addrspace(5) %"90", align 8
  %"129" = inttoptr i64 %31 to ptr
  %"85" = getelementptr inbounds i8, ptr %"129", i64 4
  %32 = load i32, ptr addrspace(5) %"96", align 4
  store i32 %32, ptr %"85", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
