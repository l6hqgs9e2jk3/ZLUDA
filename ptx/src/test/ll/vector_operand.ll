; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @vector_operand(ptr addrspace(4) byref(i64) %"77", ptr addrspace(4) byref(i64) %"78") #0 {
  %"79" = alloca i64, align 8, addrspace(5)
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i16, align 2, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"76"

"76":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"77", align 8
  store i64 %2, ptr addrspace(5) %"79", align 8
  %3 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %3, ptr addrspace(5) %"80", align 8
  %4 = load i64, ptr addrspace(5) %"79", align 8
  %"91" = inttoptr i64 %4 to ptr
  %5 = load i16, ptr %"91", align 2
  store i16 %5, ptr addrspace(5) %"81", align 2
  %6 = load i16, ptr addrspace(5) %"81", align 2
  %"75" = insertelement <2 x i16> <i16 22136, i16 undef>, i16 %6, i8 1
  %"92" = bitcast <2 x i16> %"75" to i32
  store i32 %"92", ptr addrspace(5) %"82", align 4
  %7 = load i64, ptr addrspace(5) %"80", align 8
  %8 = load i32, ptr addrspace(5) %"82", align 4
  %"93" = inttoptr i64 %7 to ptr
  store i32 %8, ptr %"93", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
