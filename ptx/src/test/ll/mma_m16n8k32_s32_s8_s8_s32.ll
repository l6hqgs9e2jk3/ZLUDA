; Function Attrs: denormal_fpenv(dynamic)
declare hidden <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32>, <2 x i32>, <4 x i32>) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(dynamic)
define hidden i32 @pack_u8(<4 x i16> %"44") #0 {
  %"161" = alloca i32, align 4, addrspace(5)
  %"162" = alloca i32, align 4, addrspace(5)
  %"163" = alloca i32, align 4, addrspace(5)
  %"164" = alloca i32, align 4, addrspace(5)
  %"165" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"152"

"152":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"112" = extractelement <4 x i16> %"44", i8 0
  %"166" = zext i16 %"112" to i32
  store i32 %"166", ptr addrspace(5) %"162", align 4
  %"113" = extractelement <4 x i16> %"44", i8 1
  %"167" = zext i16 %"113" to i32
  store i32 %"167", ptr addrspace(5) %"163", align 4
  %"114" = extractelement <4 x i16> %"44", i8 2
  %"168" = zext i16 %"114" to i32
  store i32 %"168", ptr addrspace(5) %"164", align 4
  %"115" = extractelement <4 x i16> %"44", i8 3
  %"169" = zext i16 %"115" to i32
  store i32 %"169", ptr addrspace(5) %"165", align 4
  %2 = load i32, ptr addrspace(5) %"163", align 4
  %3 = shl i32 %2, 8
  %"337" = select i1 false, i32 0, i32 %3
  store i32 %"337", ptr addrspace(5) %"163", align 4
  %4 = load i32, ptr addrspace(5) %"164", align 4
  %5 = shl i32 %4, 16
  %"339" = select i1 false, i32 0, i32 %5
  store i32 %"339", ptr addrspace(5) %"164", align 4
  %6 = load i32, ptr addrspace(5) %"165", align 4
  %7 = shl i32 %6, 24
  %"341" = select i1 false, i32 0, i32 %7
  store i32 %"341", ptr addrspace(5) %"165", align 4
  %8 = load i32, ptr addrspace(5) %"162", align 4
  store i32 %8, ptr addrspace(5) %"161", align 4
  %9 = load i32, ptr addrspace(5) %"161", align 4
  %10 = load i32, ptr addrspace(5) %"163", align 4
  %"345" = or i32 %9, %10
  store i32 %"345", ptr addrspace(5) %"161", align 4
  %11 = load i32, ptr addrspace(5) %"161", align 4
  %12 = load i32, ptr addrspace(5) %"164", align 4
  %"348" = or i32 %11, %12
  store i32 %"348", ptr addrspace(5) %"161", align 4
  %13 = load i32, ptr addrspace(5) %"161", align 4
  %14 = load i32, ptr addrspace(5) %"165", align 4
  %"351" = or i32 %13, %14
  store i32 %"351", ptr addrspace(5) %"161", align 4
  %15 = load i32, ptr addrspace(5) %"161", align 4
  ret i32 %15
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mma_m16n8k32_s32_s8_s8_s32(ptr addrspace(4) byref(i64) %"187") #2 {
  %"188" = alloca i64, align 8, addrspace(5)
  %"189" = alloca i64, align 8, addrspace(5)
  %"190" = alloca i32, align 4, addrspace(5)
  %"191" = alloca i16, align 2, addrspace(5)
  %"192" = alloca i16, align 2, addrspace(5)
  %"193" = alloca i16, align 2, addrspace(5)
  %"194" = alloca i16, align 2, addrspace(5)
  %"195" = alloca i16, align 2, addrspace(5)
  %"196" = alloca i16, align 2, addrspace(5)
  %"197" = alloca i16, align 2, addrspace(5)
  %"198" = alloca i16, align 2, addrspace(5)
  %"199" = alloca i16, align 2, addrspace(5)
  %"200" = alloca i16, align 2, addrspace(5)
  %"201" = alloca i16, align 2, addrspace(5)
  %"202" = alloca i16, align 2, addrspace(5)
  %"203" = alloca i16, align 2, addrspace(5)
  %"204" = alloca i16, align 2, addrspace(5)
  %"205" = alloca i16, align 2, addrspace(5)
  %"206" = alloca i16, align 2, addrspace(5)
  %"207" = alloca i32, align 4, addrspace(5)
  %"208" = alloca i32, align 4, addrspace(5)
  %"209" = alloca i32, align 4, addrspace(5)
  %"210" = alloca i32, align 4, addrspace(5)
  %"211" = alloca i32, align 4, addrspace(5)
  %"212" = alloca i32, align 4, addrspace(5)
  %"213" = alloca i32, align 4, addrspace(5)
  %"214" = alloca i32, align 4, addrspace(5)
  %"215" = alloca i32, align 4, addrspace(5)
  %"216" = alloca i32, align 4, addrspace(5)
  %"217" = alloca i32, align 4, addrspace(5)
  %"218" = alloca i32, align 4, addrspace(5)
  %"219" = alloca i32, align 4, addrspace(5)
  %"220" = alloca i32, align 4, addrspace(5)
  %"257" = alloca <4 x i16>, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"153"

"153":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"187", align 8
  store i64 %2, ptr addrspace(5) %"188", align 8
  %"111" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"111", ptr addrspace(5) %"190", align 4
  %3 = load i32, ptr addrspace(5) %"190", align 4
  %"223" = trunc i32 %3 to i16
  store i16 %"223", ptr addrspace(5) %"191", align 2
  %4 = load i16, ptr addrspace(5) %"191", align 2
  %"225" = mul i16 %4, 16
  store i16 %"225", ptr addrspace(5) %"191", align 2
  %5 = load i16, ptr addrspace(5) %"191", align 2
  %"227" = add i16 %5, 1
  store i16 %"227", ptr addrspace(5) %"192", align 2
  %6 = load i16, ptr addrspace(5) %"191", align 2
  %"229" = add i16 %6, 2
  store i16 %"229", ptr addrspace(5) %"193", align 2
  %7 = load i16, ptr addrspace(5) %"191", align 2
  %"231" = add i16 %7, 3
  store i16 %"231", ptr addrspace(5) %"194", align 2
  %8 = load i16, ptr addrspace(5) %"191", align 2
  %"233" = add i16 %8, 4
  store i16 %"233", ptr addrspace(5) %"195", align 2
  %9 = load i16, ptr addrspace(5) %"191", align 2
  %"235" = add i16 %9, 5
  store i16 %"235", ptr addrspace(5) %"196", align 2
  %10 = load i16, ptr addrspace(5) %"191", align 2
  %"237" = add i16 %10, 6
  store i16 %"237", ptr addrspace(5) %"197", align 2
  %11 = load i16, ptr addrspace(5) %"191", align 2
  %"239" = add i16 %11, 7
  store i16 %"239", ptr addrspace(5) %"198", align 2
  %12 = load i16, ptr addrspace(5) %"191", align 2
  %"241" = add i16 %12, 8
  store i16 %"241", ptr addrspace(5) %"199", align 2
  %13 = load i16, ptr addrspace(5) %"191", align 2
  %"243" = add i16 %13, 9
  store i16 %"243", ptr addrspace(5) %"200", align 2
  %14 = load i16, ptr addrspace(5) %"191", align 2
  %"245" = add i16 %14, 10
  store i16 %"245", ptr addrspace(5) %"201", align 2
  %15 = load i16, ptr addrspace(5) %"191", align 2
  %"247" = add i16 %15, 11
  store i16 %"247", ptr addrspace(5) %"202", align 2
  %16 = load i16, ptr addrspace(5) %"191", align 2
  %"249" = add i16 %16, 12
  store i16 %"249", ptr addrspace(5) %"203", align 2
  %17 = load i16, ptr addrspace(5) %"191", align 2
  %"251" = add i16 %17, 13
  store i16 %"251", ptr addrspace(5) %"204", align 2
  %18 = load i16, ptr addrspace(5) %"191", align 2
  %"253" = add i16 %18, 14
  store i16 %"253", ptr addrspace(5) %"205", align 2
  %19 = load i16, ptr addrspace(5) %"191", align 2
  %"255" = add i16 %19, 15
  store i16 %"255", ptr addrspace(5) %"206", align 2
  %20 = load i16, ptr addrspace(5) %"191", align 2
  %21 = load i16, ptr addrspace(5) %"192", align 2
  %22 = load i16, ptr addrspace(5) %"193", align 2
  %23 = load i16, ptr addrspace(5) %"194", align 2
  %24 = insertelement <4 x i16> undef, i16 %20, i8 0
  %25 = insertelement <4 x i16> %24, i16 %21, i8 1
  %26 = insertelement <4 x i16> %25, i16 %22, i8 2
  %"135" = insertelement <4 x i16> %26, i16 %23, i8 3
  store <4 x i16> %"135", ptr addrspace(5) %"257", align 8
  %27 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"354" = call i32 @pack_u8(<4 x i16> %27)
  store i32 %"354", ptr addrspace(5) %"211", align 4
  br label %"154"

"154":                                            ; preds = %"153"
  %28 = load i16, ptr addrspace(5) %"195", align 2
  %29 = load i16, ptr addrspace(5) %"196", align 2
  %30 = load i16, ptr addrspace(5) %"197", align 2
  %31 = load i16, ptr addrspace(5) %"198", align 2
  %32 = insertelement <4 x i16> undef, i16 %28, i8 0
  %33 = insertelement <4 x i16> %32, i16 %29, i8 1
  %34 = insertelement <4 x i16> %33, i16 %30, i8 2
  %"136" = insertelement <4 x i16> %34, i16 %31, i8 3
  store <4 x i16> %"136", ptr addrspace(5) %"257", align 8
  %35 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"355" = call i32 @pack_u8(<4 x i16> %35)
  store i32 %"355", ptr addrspace(5) %"212", align 4
  br label %"155"

"155":                                            ; preds = %"154"
  %36 = load i16, ptr addrspace(5) %"199", align 2
  %37 = load i16, ptr addrspace(5) %"200", align 2
  %38 = load i16, ptr addrspace(5) %"201", align 2
  %39 = load i16, ptr addrspace(5) %"202", align 2
  %40 = insertelement <4 x i16> undef, i16 %36, i8 0
  %41 = insertelement <4 x i16> %40, i16 %37, i8 1
  %42 = insertelement <4 x i16> %41, i16 %38, i8 2
  %"137" = insertelement <4 x i16> %42, i16 %39, i8 3
  store <4 x i16> %"137", ptr addrspace(5) %"257", align 8
  %43 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"356" = call i32 @pack_u8(<4 x i16> %43)
  store i32 %"356", ptr addrspace(5) %"213", align 4
  br label %"156"

"156":                                            ; preds = %"155"
  %44 = load i16, ptr addrspace(5) %"203", align 2
  %45 = load i16, ptr addrspace(5) %"204", align 2
  %46 = load i16, ptr addrspace(5) %"205", align 2
  %47 = load i16, ptr addrspace(5) %"206", align 2
  %48 = insertelement <4 x i16> undef, i16 %44, i8 0
  %49 = insertelement <4 x i16> %48, i16 %45, i8 1
  %50 = insertelement <4 x i16> %49, i16 %46, i8 2
  %"138" = insertelement <4 x i16> %50, i16 %47, i8 3
  store <4 x i16> %"138", ptr addrspace(5) %"257", align 8
  %51 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"357" = call i32 @pack_u8(<4 x i16> %51)
  store i32 %"357", ptr addrspace(5) %"214", align 4
  br label %"157"

"157":                                            ; preds = %"156"
  %52 = load i16, ptr addrspace(5) %"191", align 2
  %53 = load i16, ptr addrspace(5) %"192", align 2
  %54 = load i16, ptr addrspace(5) %"193", align 2
  %55 = load i16, ptr addrspace(5) %"194", align 2
  %56 = insertelement <4 x i16> undef, i16 %52, i8 0
  %57 = insertelement <4 x i16> %56, i16 %53, i8 1
  %58 = insertelement <4 x i16> %57, i16 %54, i8 2
  %"139" = insertelement <4 x i16> %58, i16 %55, i8 3
  store <4 x i16> %"139", ptr addrspace(5) %"257", align 8
  %59 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"358" = call i32 @pack_u8(<4 x i16> %59)
  store i32 %"358", ptr addrspace(5) %"215", align 4
  br label %"158"

"158":                                            ; preds = %"157"
  %60 = load i16, ptr addrspace(5) %"191", align 2
  %61 = load i16, ptr addrspace(5) %"192", align 2
  %62 = load i16, ptr addrspace(5) %"193", align 2
  %63 = load i16, ptr addrspace(5) %"194", align 2
  %64 = insertelement <4 x i16> undef, i16 %60, i8 0
  %65 = insertelement <4 x i16> %64, i16 %61, i8 1
  %66 = insertelement <4 x i16> %65, i16 %62, i8 2
  %"140" = insertelement <4 x i16> %66, i16 %63, i8 3
  store <4 x i16> %"140", ptr addrspace(5) %"257", align 8
  %67 = load <4 x i16>, ptr addrspace(5) %"257", align 8
  %"359" = call i32 @pack_u8(<4 x i16> %67)
  store i32 %"359", ptr addrspace(5) %"216", align 4
  br label %"159"

"159":                                            ; preds = %"158"
  %68 = load i16, ptr addrspace(5) %"191", align 2
  %"300" = zext i16 %68 to i32
  store i32 %"300", ptr addrspace(5) %"207", align 4
  %69 = load i16, ptr addrspace(5) %"192", align 2
  %"302" = zext i16 %69 to i32
  store i32 %"302", ptr addrspace(5) %"208", align 4
  %70 = load i16, ptr addrspace(5) %"193", align 2
  %"304" = zext i16 %70 to i32
  store i32 %"304", ptr addrspace(5) %"209", align 4
  %71 = load i16, ptr addrspace(5) %"194", align 2
  %"306" = zext i16 %71 to i32
  store i32 %"306", ptr addrspace(5) %"210", align 4
  %72 = load i32, ptr addrspace(5) %"211", align 4
  %73 = load i32, ptr addrspace(5) %"212", align 4
  %74 = load i32, ptr addrspace(5) %"213", align 4
  %75 = load i32, ptr addrspace(5) %"214", align 4
  %76 = insertelement <4 x i32> undef, i32 %72, i8 0
  %77 = insertelement <4 x i32> %76, i32 %73, i8 1
  %78 = insertelement <4 x i32> %77, i32 %74, i8 2
  %"142" = insertelement <4 x i32> %78, i32 %75, i8 3
  %79 = load i32, ptr addrspace(5) %"215", align 4
  %80 = load i32, ptr addrspace(5) %"216", align 4
  %81 = insertelement <2 x i32> undef, i32 %79, i8 0
  %"143" = insertelement <2 x i32> %81, i32 %80, i8 1
  %82 = load i32, ptr addrspace(5) %"207", align 4
  %83 = load i32, ptr addrspace(5) %"208", align 4
  %84 = load i32, ptr addrspace(5) %"209", align 4
  %85 = load i32, ptr addrspace(5) %"210", align 4
  %86 = insertelement <4 x i32> undef, i32 %82, i8 0
  %87 = insertelement <4 x i32> %86, i32 %83, i8 1
  %88 = insertelement <4 x i32> %87, i32 %84, i8 2
  %"144" = insertelement <4 x i32> %88, i32 %85, i8 3
  %"141" = call <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32> %"142", <2 x i32> %"143", <4 x i32> %"144")
  %"366" = extractelement <4 x i32> %"141", i8 0
  %"367" = extractelement <4 x i32> %"141", i8 1
  %"368" = extractelement <4 x i32> %"141", i8 2
  %"369" = extractelement <4 x i32> %"141", i8 3
  store i32 %"366", ptr addrspace(5) %"217", align 4
  store i32 %"367", ptr addrspace(5) %"218", align 4
  store i32 %"368", ptr addrspace(5) %"219", align 4
  store i32 %"369", ptr addrspace(5) %"220", align 4
  %89 = load i32, ptr addrspace(5) %"190", align 4
  %"322" = zext i32 %89 to i64
  store i64 %"322", ptr addrspace(5) %"189", align 8
  %90 = load i64, ptr addrspace(5) %"189", align 8
  %"324" = mul i64 %90, 16
  store i64 %"324", ptr addrspace(5) %"189", align 8
  %91 = load i64, ptr addrspace(5) %"188", align 8
  %92 = load i64, ptr addrspace(5) %"189", align 8
  %"326" = add i64 %91, %92
  store i64 %"326", ptr addrspace(5) %"188", align 8
  %93 = load i64, ptr addrspace(5) %"188", align 8
  %94 = load i32, ptr addrspace(5) %"217", align 4
  %"370" = inttoptr i64 %93 to ptr
  %"371" = bitcast i32 %94 to float
  store float %"371", ptr %"370", align 4
  %95 = load i64, ptr addrspace(5) %"188", align 8
  %"372" = inttoptr i64 %95 to ptr
  %"147" = getelementptr inbounds i8, ptr %"372", i64 4
  %96 = load i32, ptr addrspace(5) %"218", align 4
  %"373" = bitcast i32 %96 to float
  store float %"373", ptr %"147", align 4
  %97 = load i64, ptr addrspace(5) %"188", align 8
  %"374" = inttoptr i64 %97 to ptr
  %"149" = getelementptr inbounds i8, ptr %"374", i64 8
  %98 = load i32, ptr addrspace(5) %"219", align 4
  %"375" = bitcast i32 %98 to float
  store float %"375", ptr %"149", align 4
  %99 = load i64, ptr addrspace(5) %"188", align 8
  %"376" = inttoptr i64 %99 to ptr
  %"151" = getelementptr inbounds i8, ptr %"376", i64 12
  %100 = load i32, ptr addrspace(5) %"220", align 4
  %"377" = bitcast i32 %100 to float
  store float %"377", ptr %"151", align 4
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
