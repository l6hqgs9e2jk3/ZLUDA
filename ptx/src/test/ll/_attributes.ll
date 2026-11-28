@__ZLUDA_PTX_IMPL_ATTRIBUTE_CLOCK_RATE = hidden addrspace(4) constant i32 2124000
@__zluda_ptx_impl_grid_sync_workspace = private addrspace(1) global [2 x i32] zeroinitializer, align 8

; Function Attrs: denormal_fpenv(dynamic)
define linkonce_odr i32 @__zluda_ptx_impl_sreg_envreg(i8 %0) #0 {
  %2 = lshr i64 ptrtoint (ptr addrspace(1) @__zluda_ptx_impl_grid_sync_workspace to i64), 32
  %3 = trunc i64 %2 to i32
  %4 = icmp eq i8 %0, 1
  %5 = icmp eq i8 %0, 2
  %6 = select i1 %5, i32 ptrtoint (ptr addrspace(1) @__zluda_ptx_impl_grid_sync_workspace to i32), i32 0
  %7 = select i1 %4, i32 %3, i32 %6
  ret i32 %7
}

attributes #0 = { denormal_fpenv(dynamic) }
