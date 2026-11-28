use std::ffi::CStr;

use super::super::*;
use super::*;
use llvm_zluda::core::*;
use llvm_zluda::utils::Context;

use llvm_zluda::utils as llvm;

pub(crate) fn run(
    context: &Context,
    attributes: Attributes,
) -> Result<llvm::Module, TranslateError> {
    let module = llvm::Module::new(context, LLVM_UNNAMED);

    emit_attribute(context, &module, "clock_rate", attributes.clock_rate)?;
    emit_envreg(context, &module)?;

    if cfg!(debug_assertions) {
        if let Err(err) = module.verify() {
            panic!("{:?}", err);
        }
    }

    Ok(module)
}

fn emit_attribute(
    context: &Context,
    module: &llvm::Module,
    name: &str,
    attribute: u32,
) -> Result<(), TranslateError> {
    let name = format!("{}attribute_{}\0", ZLUDA_PTX_PREFIX, name).to_ascii_uppercase();
    let name = unsafe { CStr::from_bytes_with_nul_unchecked(name.as_bytes()) };
    let attribute_type = get_scalar_type(context.get(), ast::ScalarType::U32);
    let global = unsafe {
        LLVMAddGlobalInAddressSpace(
            module.get(),
            attribute_type,
            name.as_ptr(),
            get_state_space(ast::StateSpace::Const)?,
        )
    };
    unsafe { LLVMSetLinkage(global, llvm_zluda::LLVMLinkage::LLVMExternalLinkage) };
    unsafe { LLVMSetVisibility(global, llvm_zluda::LLVMVisibility::LLVMHiddenVisibility) };
    unsafe { LLVMSetInitializer(global, LLVMConstInt(attribute_type, attribute as u64, 0)) };
    unsafe { LLVMSetGlobalConstant(global, 1) };
    Ok(())
}

// Defines `uint32_t __zluda_ptx_impl_sreg_envreg(uint8_t index)`.
//
// CUDA uses only %envreg1 and %envreg2: together they hold the address of the
// cooperative groups grid sync workspace (%envreg1 is the high half, %envreg2
// the low half). `grid.sync()` arrives at and spins on a 32-bit counter at
// offset 4 of that workspace. The counter is self-resetting: every block adds 1,
// except block 0, which adds 0x80000001 - number_of_blocks, so the top bit flips
// after all blocks arrived and the low bits are back to zero. This means it is
// enough to provide a zero-initialized workspace once per module and no runtime
// support is required, apart from launching the kernel cooperatively, so that
// all blocks are resident.
// Limitation: concurrent cooperative launches of kernels from the same module
// share the workspace.
// The remaining environment registers are not used by CUDA and read as zero.
fn emit_envreg(context: &Context, module: &llvm::Module) -> Result<(), TranslateError> {
    let ctx = context.get();
    let i8_type = get_scalar_type(ctx, ast::ScalarType::U8);
    let i32_type = get_scalar_type(ctx, ast::ScalarType::U32);
    let i64_type = get_scalar_type(ctx, ast::ScalarType::U64);
    let workspace_type = unsafe { LLVMArrayType2(i32_type, 2) };
    let workspace = unsafe {
        LLVMAddGlobalInAddressSpace(
            module.get(),
            workspace_type,
            c"__zluda_ptx_impl_grid_sync_workspace".as_ptr(),
            get_state_space(ast::StateSpace::Global)?,
        )
    };
    unsafe { LLVMSetLinkage(workspace, llvm_zluda::LLVMLinkage::LLVMPrivateLinkage) };
    unsafe { LLVMSetInitializer(workspace, LLVMConstNull(workspace_type)) };
    unsafe { LLVMSetAlignment(workspace, 8) };
    let name = format!("{}sreg_envreg\0", ZLUDA_PTX_PREFIX);
    let name = unsafe { CStr::from_bytes_with_nul_unchecked(name.as_bytes()) };
    let mut param_types = [i8_type];
    let fn_type = unsafe { LLVMFunctionType(i32_type, param_types.as_mut_ptr(), 1, 0) };
    let fn_ = unsafe { LLVMAddFunction(module.get(), name.as_ptr(), fn_type) };
    unsafe { LLVMSetLinkage(fn_, llvm_zluda::LLVMLinkage::LLVMLinkOnceODRLinkage) };
    // Same as other ptx_impl functions, otherwise it can't be inlined into kernels
    let denormal_mode = unsafe {
        LLVMCreateDenormalFPEnvAttribute(
            ctx,
            llvm_zluda::LLVMDenormalModeKind::LLVMDenormalModeKindDynamic,
            llvm_zluda::LLVMDenormalModeKind::LLVMDenormalModeKindDynamic,
            llvm_zluda::LLVMDenormalModeKind::LLVMDenormalModeKindDynamic,
            llvm_zluda::LLVMDenormalModeKind::LLVMDenormalModeKindDynamic,
        )
    };
    unsafe { LLVMAddAttributeAtIndex(fn_, llvm_zluda::LLVMAttributeFunctionIndex, denormal_mode) };
    unsafe {
        let builder = LLVMCreateBuilderInContext(ctx);
        let entry = LLVMAppendBasicBlockInContext(ctx, fn_, LLVM_UNNAMED.as_ptr());
        LLVMPositionBuilderAtEnd(builder, entry);
        let index = LLVMGetParam(fn_, 0);
        let address = LLVMBuildPtrToInt(builder, workspace, i64_type, LLVM_UNNAMED.as_ptr());
        let high = LLVMBuildLShr(
            builder,
            address,
            LLVMConstInt(i64_type, 32, 0),
            LLVM_UNNAMED.as_ptr(),
        );
        let high = LLVMBuildTrunc(builder, high, i32_type, LLVM_UNNAMED.as_ptr());
        let low = LLVMBuildTrunc(builder, address, i32_type, LLVM_UNNAMED.as_ptr());
        let is_envreg1 = LLVMBuildICmp(
            builder,
            llvm_zluda::LLVMIntPredicate::LLVMIntEQ,
            index,
            LLVMConstInt(i8_type, 1, 0),
            LLVM_UNNAMED.as_ptr(),
        );
        let is_envreg2 = LLVMBuildICmp(
            builder,
            llvm_zluda::LLVMIntPredicate::LLVMIntEQ,
            index,
            LLVMConstInt(i8_type, 2, 0),
            LLVM_UNNAMED.as_ptr(),
        );
        let result = LLVMBuildSelect(
            builder,
            is_envreg2,
            low,
            LLVMConstInt(i32_type, 0, 0),
            LLVM_UNNAMED.as_ptr(),
        );
        let result = LLVMBuildSelect(builder, is_envreg1, high, result, LLVM_UNNAMED.as_ptr());
        LLVMBuildRet(builder, result);
        LLVMDisposeBuilder(builder);
    }
    Ok(())
}
