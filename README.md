ZLUDA is a drop-in replacement for CUDA on non-NVIDIA GPUs. ZLUDA allows running unmodified CUDA applications using non-NVIDIA GPUs with near-native performance

<div align="center">

<!-- 80x28 104.75x28  62x28-->
[<img src="https://img.shields.io/badge/quick start-green?style=for-the-badge&logo=readthedocs&logoColor=white" width="267.5" height="56">](https://zluda.readthedocs.io) [<img src="https://img.shields.io/badge/Discord-%235865F2.svg?style=for-the-badge&logo=discord&logoColor=white" width="209.5" height="56">](https://discord.gg/sg6BNzXuc7) [<img src="https://img.shields.io/badge/news-red?style=for-the-badge&logo=book&logoColor=white" width="124" height="56">](https://vosen.github.io/ZLUDA/)

<div/>

---

## About this fork

> [!WARNING]
> **This fork is vibe-coded. Use at your own risk.**

This is an unofficial fork of [vosen/ZLUDA](https://github.com/vosen/ZLUDA), made specifically to get the GPU simulation in **Marvelous Designer** running. It is not maintained, and it is not proposed upstream, so please do not report problems with it to the upstream ZLUDA project.

Changes on top of upstream (branch `cooperative-grid-sync`):

- PTX `%envreg0`..`%envreg31` special registers, with `%envreg1`/`%envreg2` providing the cooperative groups grid sync workspace (`grid.sync()`)
- `cuLaunchCooperativeKernel`, and `CU_LAUNCH_ATTRIBUTE_COOPERATIVE` in `cuLaunchKernelEx`
- a build script fix for newer cargo build directory layouts

Only single-device grid sync is supported, multi-device/multi-grid sync is not.

**Tested setup:** Linux only, running Marvelous Designer under Wine through [nvidia-libs](https://github.com/SveSop/nvidia-libs) with `CUDA_FAKE_LUID=1`, on an AMD Radeon RX 9070 XT (gfx1201) with ROCm. **Not tested on Windows.**
