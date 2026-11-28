; Function Attrs: denormal_fpenv(ieee)
define amdgpu_kernel void @cvt_f16x2_f32(ptr addrspace(4) byref(i64) %"78", ptr addrspace(4) byref(i64) %"79") #0 {
  %"80" = alloca i64, align 8, addrspace(5)
  %"81" = alloca i64, align 8, addrspace(5)
  %"82" = alloca i32, align 4, addrspace(5)
  %"83" = alloca i32, align 4, addrspace(5)
  %"84" = alloca <2 x half>, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"77"

"77":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"78", align 8
  store i64 %2, ptr addrspace(5) %"80", align 8
  %3 = load i64, ptr addrspace(4) %"79", align 8
  store i64 %3, ptr addrspace(5) %"81", align 8
  %4 = load i64, ptr addrspace(5) %"80", align 8
  %"97" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"97", align 4
  %"87" = bitcast float %5 to i32
  store i32 %"87", ptr addrspace(5) %"82", align 4
  %6 = load i64, ptr addrspace(5) %"80", align 8
  %"98" = inttoptr i64 %6 to ptr
  %"76" = getelementptr inbounds i8, ptr %"98", i64 4
  %7 = load float, ptr %"76", align 4
  %"90" = bitcast float %7 to i32
  store i32 %"90", ptr addrspace(5) %"83", align 4
  %8 = load i32, ptr addrspace(5) %"82", align 4
  %9 = load i32, ptr addrspace(5) %"83", align 4
  %"100" = bitcast i32 %8 to float
  %"101" = bitcast i32 %9 to float
  %10 = fptrunc float %"100" to half
  %11 = fptrunc float %"101" to half
  %12 = insertelement <2 x half> poison, half %10, i32 1
  %"91" = insertelement <2 x half> %12, half %11, i32 0
  store <2 x half> %"91", ptr addrspace(5) %"84", align 4
  %13 = load i64, ptr addrspace(5) %"81", align 8
  %14 = load <2 x half>, ptr addrspace(5) %"84", align 4
  %"102" = inttoptr i64 %13 to ptr addrspace(1)
  %"103" = bitcast <2 x half> %14 to i32
  store i32 %"103", ptr addrspace(1) %"102", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
