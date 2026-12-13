## 🚀 Dindows v0.1 正式发布 / Official Release

这是由 11 岁开发者独立纯汇编（NASM）手搓的 16 位实模式裸机操作系统 Shell 初始版本。
This is the initial release of a 16-bit real-mode bare-metal operating system Shell, developed entirely by an 11-year-old developer in pure NASM assembly.

### ✨ 新增功能 / Features
- 纯 NASM 汇编编写的 Bootloader（引导扇区）。
  Bootloader written entirely in NASM assembly (boot sector).
- 基于 BIOS 中断（INT 10H）的文本字符 I/O。
  Text character I/O based on BIOS interrupts (INT 10H).
- 基础的命令行交互界面。
  Basic command-line interactive interface.
- 支持 `ver` 命令查看系统版本。
  Supports the `ver` command to check the system version.

### 🚧 已知问题 / Known Issues
- 目前仅支持 16 位实模式。
  Currently only supports 16-bit real mode.
- 正在攻克 32 位保护模式及 64 位 UEFI。
  Currently working on 32-bit protected mode and 64-bit UEFI.

### 🛠️ 运行方式 / How to run
请参考 README 中的说明安装 NASM 和 QEMU 进行运行。
Please refer to the README for instructions on installing NASM and QEMU to run this.
