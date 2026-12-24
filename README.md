# Dindows

**Dindows** is a bare-metal operating system project written in NASM assembly.

Dindows 是一个使用 NASM 汇编开发的裸机操作系统项目。

> **Version status / 版本状态**
>
> The repository currently contains the v0.1 source. The subsequent 32-bit and 64-bit versions have been compiled, but their source has not yet been committed to this repository.
>
> 当前仓库包含 v0.1 源码。后续 32 位和 64 位版本已经编译完成，但源码尚未提交到本仓库。
>
> For published builds, see [Releases](../../releases).  
> 已发布的构建版本请查看 [Releases](../../releases)。

## Features / 功能

### v0.1 — 16-bit real mode

- NASM-assembled BIOS boot sector / NASM 汇编的 BIOS 启动扇区
- Basic interactive shell / 基础交互式 Shell
- `ver` command / `ver` 版本查看命令
- Keyboard input with backspace support / 支持键盘输入和退格

### Later builds — compiled, source not yet committed

- 32-bit protected mode / 32 位保护模式
- 64-bit UEFI (Fenium) / 64 位 UEFI（Fenium）
- Hand-written FAT16 support / 手写 FAT16 支持
- Custom `.del` executable loader / 自研 `.del` 可执行文件加载器
- 800×600 draggable GUI / 800×600 可拖拽 GUI
- DinLang dual-stack language / DinLang 双栈语言

## Build and run v0.1 / 编译运行 v0.1

Requirements: [NASM](https://www.nasm.us/) and [QEMU](https://www.qemu.org/).  
需要安装 [NASM](https://www.nasm.us/) 和 [QEMU](https://www.qemu.org/)。

Run from the repository root:

```sh
nasm -f bin v0.1/boot.asm -o dindows-v0.1.img
qemu-system-i386 -drive format=raw,file=dindows-v0.1.img
