%struct.f32.f32.f32.i8 = type { float, float, float, i8 }

; Function Attrs: strictfp denormal_fpenv(dynamic)
declare hidden %struct.f32.f32.f32.i8 @__zluda_ptx_impl_div_f32_part1(float, float) #0

; Function Attrs: strictfp denormal_fpenv(dynamic)
declare hidden float @__zluda_ptx_impl_div_f32_part2(float, float, float, float, float, i8) #0

; Function Attrs: strictfp denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @div_ftz(ptr addrspace(4) byref(i64) %"119", ptr addrspace(4) byref(i64) %"120") #1 {
  %"121" = alloca i64, align 8, addrspace(5)
  %"122" = alloca i64, align 8, addrspace(5)
  %"123" = alloca float, align 4, addrspace(5)
  %"124" = alloca float, align 4, addrspace(5)
  %"125" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"113"

"113":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"119", align 8
  store i64 %2, ptr addrspace(5) %"121", align 8
  %3 = load i64, ptr addrspace(4) %"120", align 8
  store i64 %3, ptr addrspace(5) %"122", align 8
  %4 = load i64, ptr addrspace(5) %"121", align 8
  %"144" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"144", align 4
  store float %5, ptr addrspace(5) %"123", align 4
  %6 = load i64, ptr addrspace(5) %"121", align 8
  %"145" = inttoptr i64 %6 to ptr
  %"76" = getelementptr inbounds i8, ptr %"145", i64 4
  %7 = load float, ptr %"76", align 4
  store float %7, ptr addrspace(5) %"124", align 4
  %8 = load float, ptr addrspace(5) %"123", align 4
  %9 = load float, ptr addrspace(5) %"124", align 4
  %"132" = call float @llvm.experimental.constrained.fmul.f32(float %8, float %9, metadata !"round.dynamic", metadata !"fpexcept.ignore")
  store float %"132", ptr addrspace(5) %"125", align 4
  %10 = load float, ptr addrspace(5) %"123", align 4
  %11 = load float, ptr addrspace(5) %"124", align 4
  %12 = call %struct.f32.f32.f32.i8 @__zluda_ptx_impl_div_f32_part1(float %10, float %11)
  %"83" = extractvalue %struct.f32.f32.f32.i8 %12, 0
  %"84" = extractvalue %struct.f32.f32.f32.i8 %12, 1
  %"85" = extractvalue %struct.f32.f32.f32.i8 %12, 2
  %"86" = extractvalue %struct.f32.f32.f32.i8 %12, 3
  call void @llvm.amdgcn.s.setreg(i32 6401, i32 0)
  %13 = load float, ptr addrspace(5) %"123", align 4
  %14 = load float, ptr addrspace(5) %"124", align 4
  %"137" = call float @__zluda_ptx_impl_div_f32_part2(float %13, float %14, float %"83", float %"84", float %"85", i8 %"86")
  store float %"137", ptr addrspace(5) %"123", align 4
  %15 = load i64, ptr addrspace(5) %"122", align 8
  %16 = load float, ptr addrspace(5) %"123", align 4
  %"146" = inttoptr i64 %15 to ptr
  store float %16, ptr %"146", align 4
  %17 = load i64, ptr addrspace(5) %"122", align 8
  %"147" = inttoptr i64 %17 to ptr
  %"78" = getelementptr inbounds i8, ptr %"147", i64 4
  %18 = load float, ptr addrspace(5) %"125", align 4
  store float %18, ptr %"78", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

; Function Attrs: nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite)
declare float @llvm.experimental.constrained.fmul.f32(float, float, metadata, metadata) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.setreg(i32 immarg, i32) #2

attributes #0 = { strictfp denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { strictfp denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite) }
