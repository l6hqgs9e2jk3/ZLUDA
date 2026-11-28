; Function Attrs: denormal_fpenv(dynamic)
declare hidden <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32>, <2 x i32>, <4 x i32>) #0

; Function Attrs: denormal_fpenv(dynamic)
declare hidden i32 @__zluda_ptx_impl_sreg_tid(i8) #0

; Function Attrs: denormal_fpenv(dynamic)
define hidden i32 @pack_u8(<4 x i16> %"44") #0 {
  %"209" = alloca i32, align 4, addrspace(5)
  %"210" = alloca i32, align 4, addrspace(5)
  %"211" = alloca i32, align 4, addrspace(5)
  %"212" = alloca i32, align 4, addrspace(5)
  %"213" = alloca i32, align 4, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"200"

"200":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %"124" = extractelement <4 x i16> %"44", i8 0
  %"214" = zext i16 %"124" to i32
  store i32 %"214", ptr addrspace(5) %"210", align 4
  %"125" = extractelement <4 x i16> %"44", i8 1
  %"215" = zext i16 %"125" to i32
  store i32 %"215", ptr addrspace(5) %"211", align 4
  %"126" = extractelement <4 x i16> %"44", i8 2
  %"216" = zext i16 %"126" to i32
  store i32 %"216", ptr addrspace(5) %"212", align 4
  %"127" = extractelement <4 x i16> %"44", i8 3
  %"217" = zext i16 %"127" to i32
  store i32 %"217", ptr addrspace(5) %"213", align 4
  %2 = load i32, ptr addrspace(5) %"211", align 4
  %3 = shl i32 %2, 8
  %"463" = select i1 false, i32 0, i32 %3
  store i32 %"463", ptr addrspace(5) %"211", align 4
  %4 = load i32, ptr addrspace(5) %"212", align 4
  %5 = shl i32 %4, 16
  %"465" = select i1 false, i32 0, i32 %5
  store i32 %"465", ptr addrspace(5) %"212", align 4
  %6 = load i32, ptr addrspace(5) %"213", align 4
  %7 = shl i32 %6, 24
  %"467" = select i1 false, i32 0, i32 %7
  store i32 %"467", ptr addrspace(5) %"213", align 4
  %8 = load i32, ptr addrspace(5) %"210", align 4
  store i32 %8, ptr addrspace(5) %"209", align 4
  %9 = load i32, ptr addrspace(5) %"209", align 4
  %10 = load i32, ptr addrspace(5) %"211", align 4
  %"471" = or i32 %9, %10
  store i32 %"471", ptr addrspace(5) %"209", align 4
  %11 = load i32, ptr addrspace(5) %"209", align 4
  %12 = load i32, ptr addrspace(5) %"212", align 4
  %"474" = or i32 %11, %12
  store i32 %"474", ptr addrspace(5) %"209", align 4
  %13 = load i32, ptr addrspace(5) %"209", align 4
  %14 = load i32, ptr addrspace(5) %"213", align 4
  %"477" = or i32 %13, %14
  store i32 %"477", ptr addrspace(5) %"209", align 4
  %15 = load i32, ptr addrspace(5) %"209", align 4
  ret i32 %15
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.amdgcn.s.dcache.inv() #1

; Function Attrs: denormal_fpenv(preservesign)
define amdgpu_kernel void @mma_m16n8k32_s32_s8_s8_s32_interleave(ptr addrspace(4) byref(i64) %"235") #2 {
  %"236" = alloca i64, align 8, addrspace(5)
  %"237" = alloca i64, align 8, addrspace(5)
  %"238" = alloca i32, align 4, addrspace(5)
  %"239" = alloca i16, align 2, addrspace(5)
  %"240" = alloca i16, align 2, addrspace(5)
  %"241" = alloca i16, align 2, addrspace(5)
  %"242" = alloca i16, align 2, addrspace(5)
  %"243" = alloca i16, align 2, addrspace(5)
  %"244" = alloca i16, align 2, addrspace(5)
  %"245" = alloca i16, align 2, addrspace(5)
  %"246" = alloca i16, align 2, addrspace(5)
  %"247" = alloca i16, align 2, addrspace(5)
  %"248" = alloca i16, align 2, addrspace(5)
  %"249" = alloca i16, align 2, addrspace(5)
  %"250" = alloca i16, align 2, addrspace(5)
  %"251" = alloca i16, align 2, addrspace(5)
  %"252" = alloca i16, align 2, addrspace(5)
  %"253" = alloca i16, align 2, addrspace(5)
  %"254" = alloca i16, align 2, addrspace(5)
  %"255" = alloca i32, align 4, addrspace(5)
  %"256" = alloca i32, align 4, addrspace(5)
  %"257" = alloca i32, align 4, addrspace(5)
  %"258" = alloca i32, align 4, addrspace(5)
  %"259" = alloca i32, align 4, addrspace(5)
  %"260" = alloca i32, align 4, addrspace(5)
  %"261" = alloca i32, align 4, addrspace(5)
  %"262" = alloca i32, align 4, addrspace(5)
  %"263" = alloca i32, align 4, addrspace(5)
  %"264" = alloca i32, align 4, addrspace(5)
  %"265" = alloca i32, align 4, addrspace(5)
  %"266" = alloca i32, align 4, addrspace(5)
  %"267" = alloca i32, align 4, addrspace(5)
  %"268" = alloca i32, align 4, addrspace(5)
  %"269" = alloca i32, align 4, addrspace(5)
  %"270" = alloca i32, align 4, addrspace(5)
  %"271" = alloca i32, align 4, addrspace(5)
  %"272" = alloca i32, align 4, addrspace(5)
  %"273" = alloca i32, align 4, addrspace(5)
  %"274" = alloca i32, align 4, addrspace(5)
  %"275" = alloca i32, align 4, addrspace(5)
  %"276" = alloca i32, align 4, addrspace(5)
  %"277" = alloca i32, align 4, addrspace(5)
  %"278" = alloca i32, align 4, addrspace(5)
  %"279" = alloca i32, align 4, addrspace(5)
  %"280" = alloca i32, align 4, addrspace(5)
  %"317" = alloca <4 x i16>, align 8, addrspace(5)
  br label %1

1:                                                ; preds = %0
  br label %"201"

"201":                                            ; preds = %1
  call void @llvm.amdgcn.s.dcache.inv()
  %2 = load i64, ptr addrspace(4) %"235", align 8
  store i64 %2, ptr addrspace(5) %"236", align 8
  %"123" = call i32 @__zluda_ptx_impl_sreg_tid(i8 0)
  store i32 %"123", ptr addrspace(5) %"238", align 4
  %3 = load i32, ptr addrspace(5) %"238", align 4
  %"283" = trunc i32 %3 to i16
  store i16 %"283", ptr addrspace(5) %"239", align 2
  %4 = load i16, ptr addrspace(5) %"239", align 2
  %"285" = mul i16 %4, 16
  store i16 %"285", ptr addrspace(5) %"239", align 2
  %5 = load i16, ptr addrspace(5) %"239", align 2
  %"287" = add i16 %5, 1
  store i16 %"287", ptr addrspace(5) %"240", align 2
  %6 = load i16, ptr addrspace(5) %"239", align 2
  %"289" = add i16 %6, 2
  store i16 %"289", ptr addrspace(5) %"241", align 2
  %7 = load i16, ptr addrspace(5) %"239", align 2
  %"291" = add i16 %7, 3
  store i16 %"291", ptr addrspace(5) %"242", align 2
  %8 = load i16, ptr addrspace(5) %"239", align 2
  %"293" = add i16 %8, 4
  store i16 %"293", ptr addrspace(5) %"243", align 2
  %9 = load i16, ptr addrspace(5) %"239", align 2
  %"295" = add i16 %9, 5
  store i16 %"295", ptr addrspace(5) %"244", align 2
  %10 = load i16, ptr addrspace(5) %"239", align 2
  %"297" = add i16 %10, 6
  store i16 %"297", ptr addrspace(5) %"245", align 2
  %11 = load i16, ptr addrspace(5) %"239", align 2
  %"299" = add i16 %11, 7
  store i16 %"299", ptr addrspace(5) %"246", align 2
  %12 = load i16, ptr addrspace(5) %"239", align 2
  %"301" = add i16 %12, 8
  store i16 %"301", ptr addrspace(5) %"247", align 2
  %13 = load i16, ptr addrspace(5) %"239", align 2
  %"303" = add i16 %13, 9
  store i16 %"303", ptr addrspace(5) %"248", align 2
  %14 = load i16, ptr addrspace(5) %"239", align 2
  %"305" = add i16 %14, 10
  store i16 %"305", ptr addrspace(5) %"249", align 2
  %15 = load i16, ptr addrspace(5) %"239", align 2
  %"307" = add i16 %15, 11
  store i16 %"307", ptr addrspace(5) %"250", align 2
  %16 = load i16, ptr addrspace(5) %"239", align 2
  %"309" = add i16 %16, 12
  store i16 %"309", ptr addrspace(5) %"251", align 2
  %17 = load i16, ptr addrspace(5) %"239", align 2
  %"311" = add i16 %17, 13
  store i16 %"311", ptr addrspace(5) %"252", align 2
  %18 = load i16, ptr addrspace(5) %"239", align 2
  %"313" = add i16 %18, 14
  store i16 %"313", ptr addrspace(5) %"253", align 2
  %19 = load i16, ptr addrspace(5) %"239", align 2
  %"315" = add i16 %19, 15
  store i16 %"315", ptr addrspace(5) %"254", align 2
  %20 = load i16, ptr addrspace(5) %"239", align 2
  %21 = load i16, ptr addrspace(5) %"240", align 2
  %22 = load i16, ptr addrspace(5) %"241", align 2
  %23 = load i16, ptr addrspace(5) %"242", align 2
  %24 = insertelement <4 x i16> undef, i16 %20, i8 0
  %25 = insertelement <4 x i16> %24, i16 %21, i8 1
  %26 = insertelement <4 x i16> %25, i16 %22, i8 2
  %"147" = insertelement <4 x i16> %26, i16 %23, i8 3
  store <4 x i16> %"147", ptr addrspace(5) %"317", align 8
  %27 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"480" = call i32 @pack_u8(<4 x i16> %27)
  store i32 %"480", ptr addrspace(5) %"259", align 4
  br label %"202"

"202":                                            ; preds = %"201"
  %28 = load i16, ptr addrspace(5) %"243", align 2
  %29 = load i16, ptr addrspace(5) %"244", align 2
  %30 = load i16, ptr addrspace(5) %"245", align 2
  %31 = load i16, ptr addrspace(5) %"246", align 2
  %32 = insertelement <4 x i16> undef, i16 %28, i8 0
  %33 = insertelement <4 x i16> %32, i16 %29, i8 1
  %34 = insertelement <4 x i16> %33, i16 %30, i8 2
  %"148" = insertelement <4 x i16> %34, i16 %31, i8 3
  store <4 x i16> %"148", ptr addrspace(5) %"317", align 8
  %35 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"481" = call i32 @pack_u8(<4 x i16> %35)
  store i32 %"481", ptr addrspace(5) %"260", align 4
  br label %"203"

"203":                                            ; preds = %"202"
  %36 = load i16, ptr addrspace(5) %"247", align 2
  %37 = load i16, ptr addrspace(5) %"248", align 2
  %38 = load i16, ptr addrspace(5) %"249", align 2
  %39 = load i16, ptr addrspace(5) %"250", align 2
  %40 = insertelement <4 x i16> undef, i16 %36, i8 0
  %41 = insertelement <4 x i16> %40, i16 %37, i8 1
  %42 = insertelement <4 x i16> %41, i16 %38, i8 2
  %"149" = insertelement <4 x i16> %42, i16 %39, i8 3
  store <4 x i16> %"149", ptr addrspace(5) %"317", align 8
  %43 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"482" = call i32 @pack_u8(<4 x i16> %43)
  store i32 %"482", ptr addrspace(5) %"261", align 4
  br label %"204"

"204":                                            ; preds = %"203"
  %44 = load i16, ptr addrspace(5) %"251", align 2
  %45 = load i16, ptr addrspace(5) %"252", align 2
  %46 = load i16, ptr addrspace(5) %"253", align 2
  %47 = load i16, ptr addrspace(5) %"254", align 2
  %48 = insertelement <4 x i16> undef, i16 %44, i8 0
  %49 = insertelement <4 x i16> %48, i16 %45, i8 1
  %50 = insertelement <4 x i16> %49, i16 %46, i8 2
  %"150" = insertelement <4 x i16> %50, i16 %47, i8 3
  store <4 x i16> %"150", ptr addrspace(5) %"317", align 8
  %51 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"483" = call i32 @pack_u8(<4 x i16> %51)
  store i32 %"483", ptr addrspace(5) %"262", align 4
  br label %"205"

"205":                                            ; preds = %"204"
  %52 = load i16, ptr addrspace(5) %"239", align 2
  %53 = load i16, ptr addrspace(5) %"240", align 2
  %54 = load i16, ptr addrspace(5) %"241", align 2
  %55 = load i16, ptr addrspace(5) %"242", align 2
  %56 = insertelement <4 x i16> undef, i16 %52, i8 0
  %57 = insertelement <4 x i16> %56, i16 %53, i8 1
  %58 = insertelement <4 x i16> %57, i16 %54, i8 2
  %"151" = insertelement <4 x i16> %58, i16 %55, i8 3
  store <4 x i16> %"151", ptr addrspace(5) %"317", align 8
  %59 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"484" = call i32 @pack_u8(<4 x i16> %59)
  store i32 %"484", ptr addrspace(5) %"263", align 4
  br label %"206"

"206":                                            ; preds = %"205"
  %60 = load i16, ptr addrspace(5) %"243", align 2
  %61 = load i16, ptr addrspace(5) %"244", align 2
  %62 = load i16, ptr addrspace(5) %"245", align 2
  %63 = load i16, ptr addrspace(5) %"246", align 2
  %64 = insertelement <4 x i16> undef, i16 %60, i8 0
  %65 = insertelement <4 x i16> %64, i16 %61, i8 1
  %66 = insertelement <4 x i16> %65, i16 %62, i8 2
  %"152" = insertelement <4 x i16> %66, i16 %63, i8 3
  store <4 x i16> %"152", ptr addrspace(5) %"317", align 8
  %67 = load <4 x i16>, ptr addrspace(5) %"317", align 8
  %"485" = call i32 @pack_u8(<4 x i16> %67)
  store i32 %"485", ptr addrspace(5) %"264", align 4
  br label %"207"

"207":                                            ; preds = %"206"
  %68 = load i16, ptr addrspace(5) %"239", align 2
  %"360" = zext i16 %68 to i32
  store i32 %"360", ptr addrspace(5) %"255", align 4
  %69 = load i16, ptr addrspace(5) %"240", align 2
  %"362" = zext i16 %69 to i32
  store i32 %"362", ptr addrspace(5) %"256", align 4
  %70 = load i16, ptr addrspace(5) %"241", align 2
  %"364" = zext i16 %70 to i32
  store i32 %"364", ptr addrspace(5) %"257", align 4
  %71 = load i16, ptr addrspace(5) %"242", align 2
  %"366" = zext i16 %71 to i32
  store i32 %"366", ptr addrspace(5) %"258", align 4
  %72 = load i32, ptr addrspace(5) %"259", align 4
  %73 = load i32, ptr addrspace(5) %"260", align 4
  %74 = load i32, ptr addrspace(5) %"261", align 4
  %75 = load i32, ptr addrspace(5) %"262", align 4
  %76 = insertelement <4 x i32> undef, i32 %72, i8 0
  %77 = insertelement <4 x i32> %76, i32 %73, i8 1
  %78 = insertelement <4 x i32> %77, i32 %74, i8 2
  %"154" = insertelement <4 x i32> %78, i32 %75, i8 3
  %79 = load i32, ptr addrspace(5) %"263", align 4
  %80 = load i32, ptr addrspace(5) %"264", align 4
  %81 = insertelement <2 x i32> undef, i32 %79, i8 0
  %"155" = insertelement <2 x i32> %81, i32 %80, i8 1
  %82 = load i32, ptr addrspace(5) %"255", align 4
  %83 = load i32, ptr addrspace(5) %"256", align 4
  %84 = load i32, ptr addrspace(5) %"257", align 4
  %85 = load i32, ptr addrspace(5) %"258", align 4
  %86 = insertelement <4 x i32> undef, i32 %82, i8 0
  %87 = insertelement <4 x i32> %86, i32 %83, i8 1
  %88 = insertelement <4 x i32> %87, i32 %84, i8 2
  %"156" = insertelement <4 x i32> %88, i32 %85, i8 3
  %"153" = call <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32> %"154", <2 x i32> %"155", <4 x i32> %"156")
  %"492" = extractelement <4 x i32> %"153", i8 0
  %"493" = extractelement <4 x i32> %"153", i8 1
  %"494" = extractelement <4 x i32> %"153", i8 2
  %"495" = extractelement <4 x i32> %"153", i8 3
  store i32 %"492", ptr addrspace(5) %"265", align 4
  store i32 %"493", ptr addrspace(5) %"266", align 4
  store i32 %"494", ptr addrspace(5) %"267", align 4
  store i32 %"495", ptr addrspace(5) %"268", align 4
  %89 = load i32, ptr addrspace(5) %"262", align 4
  %90 = load i32, ptr addrspace(5) %"261", align 4
  %91 = load i32, ptr addrspace(5) %"260", align 4
  %92 = load i32, ptr addrspace(5) %"259", align 4
  %93 = insertelement <4 x i32> undef, i32 %89, i8 0
  %94 = insertelement <4 x i32> %93, i32 %90, i8 1
  %95 = insertelement <4 x i32> %94, i32 %91, i8 2
  %"158" = insertelement <4 x i32> %95, i32 %92, i8 3
  %96 = load i32, ptr addrspace(5) %"264", align 4
  %97 = load i32, ptr addrspace(5) %"263", align 4
  %98 = insertelement <2 x i32> undef, i32 %96, i8 0
  %"159" = insertelement <2 x i32> %98, i32 %97, i8 1
  %99 = load i32, ptr addrspace(5) %"255", align 4
  %100 = load i32, ptr addrspace(5) %"256", align 4
  %101 = load i32, ptr addrspace(5) %"257", align 4
  %102 = load i32, ptr addrspace(5) %"258", align 4
  %103 = insertelement <4 x i32> undef, i32 %99, i8 0
  %104 = insertelement <4 x i32> %103, i32 %100, i8 1
  %105 = insertelement <4 x i32> %104, i32 %101, i8 2
  %"160" = insertelement <4 x i32> %105, i32 %102, i8 3
  %"157" = call <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32> %"158", <2 x i32> %"159", <4 x i32> %"160")
  %"502" = extractelement <4 x i32> %"157", i8 0
  %"503" = extractelement <4 x i32> %"157", i8 1
  %"504" = extractelement <4 x i32> %"157", i8 2
  %"505" = extractelement <4 x i32> %"157", i8 3
  store i32 %"502", ptr addrspace(5) %"269", align 4
  store i32 %"503", ptr addrspace(5) %"270", align 4
  store i32 %"504", ptr addrspace(5) %"271", align 4
  store i32 %"505", ptr addrspace(5) %"272", align 4
  %106 = load i32, ptr addrspace(5) %"259", align 4
  %107 = load i32, ptr addrspace(5) %"260", align 4
  %108 = load i32, ptr addrspace(5) %"261", align 4
  %109 = load i32, ptr addrspace(5) %"262", align 4
  %110 = insertelement <4 x i32> undef, i32 %106, i8 0
  %111 = insertelement <4 x i32> %110, i32 %107, i8 1
  %112 = insertelement <4 x i32> %111, i32 %108, i8 2
  %"162" = insertelement <4 x i32> %112, i32 %109, i8 3
  %113 = load i32, ptr addrspace(5) %"264", align 4
  %114 = load i32, ptr addrspace(5) %"263", align 4
  %115 = insertelement <2 x i32> undef, i32 %113, i8 0
  %"163" = insertelement <2 x i32> %115, i32 %114, i8 1
  %116 = load i32, ptr addrspace(5) %"255", align 4
  %117 = load i32, ptr addrspace(5) %"256", align 4
  %118 = load i32, ptr addrspace(5) %"257", align 4
  %119 = load i32, ptr addrspace(5) %"258", align 4
  %120 = insertelement <4 x i32> undef, i32 %116, i8 0
  %121 = insertelement <4 x i32> %120, i32 %117, i8 1
  %122 = insertelement <4 x i32> %121, i32 %118, i8 2
  %"164" = insertelement <4 x i32> %122, i32 %119, i8 3
  %"161" = call <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32> %"162", <2 x i32> %"163", <4 x i32> %"164")
  %"512" = extractelement <4 x i32> %"161", i8 0
  %"513" = extractelement <4 x i32> %"161", i8 1
  %"514" = extractelement <4 x i32> %"161", i8 2
  %"515" = extractelement <4 x i32> %"161", i8 3
  store i32 %"512", ptr addrspace(5) %"273", align 4
  store i32 %"513", ptr addrspace(5) %"274", align 4
  store i32 %"514", ptr addrspace(5) %"275", align 4
  store i32 %"515", ptr addrspace(5) %"276", align 4
  %123 = load i32, ptr addrspace(5) %"262", align 4
  %124 = load i32, ptr addrspace(5) %"261", align 4
  %125 = load i32, ptr addrspace(5) %"260", align 4
  %126 = load i32, ptr addrspace(5) %"259", align 4
  %127 = insertelement <4 x i32> undef, i32 %123, i8 0
  %128 = insertelement <4 x i32> %127, i32 %124, i8 1
  %129 = insertelement <4 x i32> %128, i32 %125, i8 2
  %"166" = insertelement <4 x i32> %129, i32 %126, i8 3
  %130 = load i32, ptr addrspace(5) %"263", align 4
  %131 = load i32, ptr addrspace(5) %"263", align 4
  %132 = insertelement <2 x i32> undef, i32 %130, i8 0
  %"167" = insertelement <2 x i32> %132, i32 %131, i8 1
  %133 = load i32, ptr addrspace(5) %"255", align 4
  %134 = load i32, ptr addrspace(5) %"256", align 4
  %135 = load i32, ptr addrspace(5) %"257", align 4
  %136 = load i32, ptr addrspace(5) %"258", align 4
  %137 = insertelement <4 x i32> undef, i32 %133, i8 0
  %138 = insertelement <4 x i32> %137, i32 %134, i8 1
  %139 = insertelement <4 x i32> %138, i32 %135, i8 2
  %"168" = insertelement <4 x i32> %139, i32 %136, i8 3
  %"165" = call <4 x i32> @__zluda_ptx_impl_mma_sync_aligned_m16n8k32_row_col_s32_s8_s8_s32(<4 x i32> %"166", <2 x i32> %"167", <4 x i32> %"168")
  %"522" = extractelement <4 x i32> %"165", i8 0
  %"523" = extractelement <4 x i32> %"165", i8 1
  %"524" = extractelement <4 x i32> %"165", i8 2
  %"525" = extractelement <4 x i32> %"165", i8 3
  store i32 %"522", ptr addrspace(5) %"277", align 4
  store i32 %"523", ptr addrspace(5) %"278", align 4
  store i32 %"524", ptr addrspace(5) %"279", align 4
  store i32 %"525", ptr addrspace(5) %"280", align 4
  %140 = load i32, ptr addrspace(5) %"238", align 4
  %"424" = zext i32 %140 to i64
  store i64 %"424", ptr addrspace(5) %"237", align 8
  %141 = load i64, ptr addrspace(5) %"237", align 8
  %"426" = mul i64 %141, 64
  store i64 %"426", ptr addrspace(5) %"237", align 8
  %142 = load i64, ptr addrspace(5) %"236", align 8
  %143 = load i64, ptr addrspace(5) %"237", align 8
  %"428" = add i64 %142, %143
  store i64 %"428", ptr addrspace(5) %"236", align 8
  %144 = load i64, ptr addrspace(5) %"236", align 8
  %145 = load i32, ptr addrspace(5) %"265", align 4
  %"526" = inttoptr i64 %144 to ptr
  store i32 %145, ptr %"526", align 4
  %146 = load i64, ptr addrspace(5) %"236", align 8
  %"527" = inttoptr i64 %146 to ptr
  %"171" = getelementptr inbounds i8, ptr %"527", i64 4
  %147 = load i32, ptr addrspace(5) %"266", align 4
  store i32 %147, ptr %"171", align 4
  %148 = load i64, ptr addrspace(5) %"236", align 8
  %"528" = inttoptr i64 %148 to ptr
  %"173" = getelementptr inbounds i8, ptr %"528", i64 8
  %149 = load i32, ptr addrspace(5) %"267", align 4
  store i32 %149, ptr %"173", align 4
  %150 = load i64, ptr addrspace(5) %"236", align 8
  %"529" = inttoptr i64 %150 to ptr
  %"175" = getelementptr inbounds i8, ptr %"529", i64 12
  %151 = load i32, ptr addrspace(5) %"268", align 4
  store i32 %151, ptr %"175", align 4
  %152 = load i64, ptr addrspace(5) %"236", align 8
  %"530" = inttoptr i64 %152 to ptr
  %"177" = getelementptr inbounds i8, ptr %"530", i64 16
  %153 = load i32, ptr addrspace(5) %"269", align 4
  store i32 %153, ptr %"177", align 4
  %154 = load i64, ptr addrspace(5) %"236", align 8
  %"531" = inttoptr i64 %154 to ptr
  %"179" = getelementptr inbounds i8, ptr %"531", i64 20
  %155 = load i32, ptr addrspace(5) %"270", align 4
  store i32 %155, ptr %"179", align 4
  %156 = load i64, ptr addrspace(5) %"236", align 8
  %"532" = inttoptr i64 %156 to ptr
  %"181" = getelementptr inbounds i8, ptr %"532", i64 24
  %157 = load i32, ptr addrspace(5) %"271", align 4
  store i32 %157, ptr %"181", align 4
  %158 = load i64, ptr addrspace(5) %"236", align 8
  %"533" = inttoptr i64 %158 to ptr
  %"183" = getelementptr inbounds i8, ptr %"533", i64 28
  %159 = load i32, ptr addrspace(5) %"272", align 4
  store i32 %159, ptr %"183", align 4
  %160 = load i64, ptr addrspace(5) %"236", align 8
  %"534" = inttoptr i64 %160 to ptr
  %"185" = getelementptr inbounds i8, ptr %"534", i64 32
  %161 = load i32, ptr addrspace(5) %"273", align 4
  store i32 %161, ptr %"185", align 4
  %162 = load i64, ptr addrspace(5) %"236", align 8
  %"535" = inttoptr i64 %162 to ptr
  %"187" = getelementptr inbounds i8, ptr %"535", i64 36
  %163 = load i32, ptr addrspace(5) %"274", align 4
  store i32 %163, ptr %"187", align 4
  %164 = load i64, ptr addrspace(5) %"236", align 8
  %"536" = inttoptr i64 %164 to ptr
  %"189" = getelementptr inbounds i8, ptr %"536", i64 40
  %165 = load i32, ptr addrspace(5) %"275", align 4
  store i32 %165, ptr %"189", align 4
  %166 = load i64, ptr addrspace(5) %"236", align 8
  %"537" = inttoptr i64 %166 to ptr
  %"191" = getelementptr inbounds i8, ptr %"537", i64 44
  %167 = load i32, ptr addrspace(5) %"276", align 4
  store i32 %167, ptr %"191", align 4
  %168 = load i64, ptr addrspace(5) %"236", align 8
  %"538" = inttoptr i64 %168 to ptr
  %"193" = getelementptr inbounds i8, ptr %"538", i64 48
  %169 = load i32, ptr addrspace(5) %"277", align 4
  store i32 %169, ptr %"193", align 4
  %170 = load i64, ptr addrspace(5) %"236", align 8
  %"539" = inttoptr i64 %170 to ptr
  %"195" = getelementptr inbounds i8, ptr %"539", i64 52
  %171 = load i32, ptr addrspace(5) %"278", align 4
  store i32 %171, ptr %"195", align 4
  %172 = load i64, ptr addrspace(5) %"236", align 8
  %"540" = inttoptr i64 %172 to ptr
  %"197" = getelementptr inbounds i8, ptr %"540", i64 56
  %173 = load i32, ptr addrspace(5) %"279", align 4
  store i32 %173, ptr %"197", align 4
  %174 = load i64, ptr addrspace(5) %"236", align 8
  %"541" = inttoptr i64 %174 to ptr
  %"199" = getelementptr inbounds i8, ptr %"541", i64 60
  %175 = load i32, ptr addrspace(5) %"280", align 4
  store i32 %175, ptr %"199", align 4
  ret void
}

attributes #0 = { denormal_fpenv(dynamic) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
attributes #2 = { denormal_fpenv(preservesign) "amdgpu-ieee"="false" "amdgpu-unsafe-fp-atomics"="true" "no-trapping-math"="true" "target-features"="+wavefrontsize32,-wavefrontsize64,+cumode,+precise-memory" "uniform-work-group-size"="true" }
