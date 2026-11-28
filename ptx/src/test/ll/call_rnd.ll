; Function Attrs: strictfp denormal_fpenv(dynamic)
define hidden float @add_rm(float %"123", float %"124") #0 {
  %"172" = alloca float, align 4, addrspace(5)
  %"173" = alloca float, align 4, addrspace(5)
  %"174" = alloca float, align 4, addrspace(5)
  %"175" = alloca float, align 4, addrspace(5)
  %"176" = alloca float, align 4, addrspace(5)
  %"177" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"133"

"133":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  call void @llvm.amdgcn.s.setreg(i32 6145, i32 2)
  br label %"131"

"131":                                            ; preds = %"133"
  store float %"123", ptr addrspace(5) %"174", align 4
  store float %"124", ptr addrspace(5) %"175", align 4
  %2 = load float, ptr addrspace(5) %"174", align 4
  store float %2, ptr addrspace(5) %"176", align 4
  %3 = load float, ptr addrspace(5) %"175", align 4
  store float %3, ptr addrspace(5) %"177", align 4
  %4 = load float, ptr addrspace(5) %"176", align 4
  %5 = load float, ptr addrspace(5) %"177", align 4
  %"180" = call float @llvm.experimental.constrained.fadd.f32(float %4, float %5, metadata !"round.dynamic", metadata !"fpexcept.ignore")
  store float %"180", ptr addrspace(5) %"176", align 4
  %6 = load float, ptr addrspace(5) %"176", align 4
  store float %6, ptr addrspace(5) %"173", align 4
  %7 = load float, ptr addrspace(5) %"173", align 4
  store float %7, ptr addrspace(5) %"172", align 4
  %8 = load float, ptr addrspace(5) %"172", align 4
  ret float %8
}

; Function Attrs: strictfp denormal_fpenv(dynamic)
define hidden float @add_rp(float %"126", float %"127") #0 {
  %"185" = alloca float, align 4, addrspace(5)
  %"186" = alloca float, align 4, addrspace(5)
  %"187" = alloca float, align 4, addrspace(5)
  %"188" = alloca float, align 4, addrspace(5)
  %"189" = alloca float, align 4, addrspace(5)
  %"190" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"132"

"132":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  store float %"126", ptr addrspace(5) %"187", align 4
  store float %"127", ptr addrspace(5) %"188", align 4
  %2 = load float, ptr addrspace(5) %"187", align 4
  store float %2, ptr addrspace(5) %"189", align 4
  %3 = load float, ptr addrspace(5) %"188", align 4
  store float %3, ptr addrspace(5) %"190", align 4
  %4 = load float, ptr addrspace(5) %"189", align 4
  %5 = load float, ptr addrspace(5) %"190", align 4
  %"193" = call float @llvm.experimental.constrained.fadd.f32(float %4, float %5, metadata !"round.dynamic", metadata !"fpexcept.ignore")
  store float %"193", ptr addrspace(5) %"189", align 4
  %6 = load float, ptr addrspace(5) %"189", align 4
  store float %6, ptr addrspace(5) %"186", align 4
  %7 = load float, ptr addrspace(5) %"186", align 4
  store float %7, ptr addrspace(5) %"185", align 4
  %8 = load float, ptr addrspace(5) %"185", align 4
  ret float %8
}

; Function Attrs: strictfp denormal_fpenv(preservesign, float: ieee)
define amdgpu_kernel void @call_rnd(ptr addrspace(4) byref(i64) %"136", ptr addrspace(4) byref(i64) %"137") #1 {
  %"138" = alloca i64, align 8, addrspace(5)
  %"139" = alloca i64, align 8, addrspace(5)
  %"140" = alloca float, align 4, addrspace(5)
  %"141" = alloca float, align 4, addrspace(5)
  %"142" = alloca float, align 4, addrspace(5)
  %"143" = alloca float, align 4, addrspace(5)
  %"144" = alloca float, align 4, addrspace(5)
  %"145" = alloca float, align 4, addrspace(5)
  %"146" = alloca float, align 4, addrspace(5)
  %"147" = alloca float, align 4, addrspace(5)
  %"148" = alloca float, align 4, addrspace(5)
  %"149" = alloca float, align 4, addrspace(5)
  %"150" = alloca float, align 4, addrspace(5)
  %"151" = alloca float, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"128"

"128":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  call void @llvm.amdgcn.s.setreg(i32 6145, i32 1)
  %2 = load i64, ptr addrspace(4) %"136", align 8
  store i64 %2, ptr addrspace(5) %"138", align 8
  %3 = load i64, ptr addrspace(4) %"137", align 8
  store i64 %3, ptr addrspace(5) %"139", align 8
  %4 = load i64, ptr addrspace(5) %"138", align 8
  %"198" = inttoptr i64 %4 to ptr
  %5 = load float, ptr %"198", align 4
  store float %5, ptr addrspace(5) %"140", align 4
  %6 = load i64, ptr addrspace(5) %"138", align 8
  %"199" = inttoptr i64 %6 to ptr
  %"103" = getelementptr inbounds i8, ptr %"199", i64 4
  %7 = load float, ptr %"103", align 4
  store float %7, ptr addrspace(5) %"141", align 4
  %8 = load i64, ptr addrspace(5) %"138", align 8
  %"200" = inttoptr i64 %8 to ptr
  %"105" = getelementptr inbounds i8, ptr %"200", i64 8
  %9 = load float, ptr %"105", align 4
  store float %9, ptr addrspace(5) %"142", align 4
  %10 = load i64, ptr addrspace(5) %"138", align 8
  %"201" = inttoptr i64 %10 to ptr
  %"107" = getelementptr inbounds i8, ptr %"201", i64 12
  %11 = load float, ptr %"107", align 4
  store float %11, ptr addrspace(5) %"143", align 4
  %12 = load float, ptr addrspace(5) %"140", align 4
  store float %12, ptr addrspace(5) %"146", align 4
  %13 = load float, ptr addrspace(5) %"141", align 4
  store float %13, ptr addrspace(5) %"147", align 4
  %14 = load float, ptr addrspace(5) %"146", align 4
  %15 = load float, ptr addrspace(5) %"147", align 4
  %"118" = call float @add_rp(float %14, float %15)
  br label %"129"

"129":                                            ; preds = %"128"
  store float %"118", ptr addrspace(5) %"148", align 4
  %16 = load float, ptr addrspace(5) %"148", align 4
  store float %16, ptr addrspace(5) %"144", align 4
  %17 = load i64, ptr addrspace(5) %"139", align 8
  %18 = load float, ptr addrspace(5) %"144", align 4
  %"202" = inttoptr i64 %17 to ptr
  store float %18, ptr %"202", align 4
  %19 = load float, ptr addrspace(5) %"142", align 4
  store float %19, ptr addrspace(5) %"149", align 4
  %20 = load float, ptr addrspace(5) %"143", align 4
  store float %20, ptr addrspace(5) %"150", align 4
  %21 = load float, ptr addrspace(5) %"149", align 4
  %22 = load float, ptr addrspace(5) %"150", align 4
  %"121" = call float @add_rm(float %21, float %22)
  br label %"130"

"130":                                            ; preds = %"129"
  store float %"121", ptr addrspace(5) %"151", align 4
  %23 = load float, ptr addrspace(5) %"151", align 4
  store float %23, ptr addrspace(5) %"145", align 4
  %24 = load i64, ptr addrspace(5) %"139", align 8
  %"203" = inttoptr i64 %24 to ptr
  %"109" = getelementptr inbounds i8, ptr %"203", i64 4
  %25 = load float, ptr addrspace(5) %"145", align 4
  store float %25, ptr %"109", align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.setreg(i32 immarg, i32) #2

; Function Attrs: nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite)
declare float @llvm.experimental.constrained.fadd.f32(float, float, metadata, metadata) #3

attributes #0 = { strictfp denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { strictfp denormal_fpenv(preservesign, float: ieee) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite) }
