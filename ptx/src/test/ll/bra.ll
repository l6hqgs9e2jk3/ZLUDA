; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @bra(ptr addrspace(4) byref(i64) %"80", ptr addrspace(4) byref(i64) %"81") #0 {
  %"82" = alloca i64, align 8, addrspace(5)
  %"83" = alloca i64, align 8, addrspace(5)
  %"84" = alloca i64, align 8, addrspace(5)
  %"85" = alloca i64, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"79"

"79":                                             ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"80", align 8
  store i64 %2, ptr addrspace(5) %"82", align 8
  %3 = load i64, ptr addrspace(4) %"81", align 8
  store i64 %3, ptr addrspace(5) %"83", align 8
  %4 = load i64, ptr addrspace(5) %"82", align 8
  %"94" = inttoptr i64 %4 to ptr
  %5 = load i64, ptr %"94", align 8
  store i64 %5, ptr addrspace(5) %"84", align 8
  br label %"45"

"45":                                             ; preds = %"79"
  %6 = load i64, ptr addrspace(5) %"84", align 8
  %"90" = add i64 %6, 1
  store i64 %"90", ptr addrspace(5) %"85", align 8
  br label %"47"

"47":                                             ; preds = %"45"
  %7 = load i64, ptr addrspace(5) %"83", align 8
  %8 = load i64, ptr addrspace(5) %"85", align 8
  %"95" = inttoptr i64 %7 to ptr
  store i64 %8, ptr %"95", align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

attributes #0 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
