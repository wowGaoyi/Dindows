\# Dindows Fenium - v0.1

一个由 11 岁开发者纯汇编（NASM）手搓的 16 位实模式引导扇区操作系统。



\## 🚀 运行方式

1\. 安装 NASM 和 QEMU。

2\. 编译：`nasm -f bin boot.asm -o boot.bin`

3\. 运行：`qemu-system-i386 -drive format=raw,file=boot.bin`



输入 `ver` 查看系统版本。









\# Dindows Fenium - v0.1



A 16-bit real-mode bootloader shell written from scratch in pure NASM assembly by an 11-year-old developer.



\## 🚀 Features

\* Pure 512-byte assembly bootloader.

\* BIOS interrupt-driven character I/O (supports backspace and enter).

\* Basic shell interaction (type `ver` to see the system version).



\## 🛠️ How to Build \& Run

You need \[NASM](https://www.nasm.us/) and \[QEMU](https://www.qemu.org/) installed.



```bash

\# Build the boot binary

nasm -f bin boot.asm -o boot.bin



\# Run with QEMU

qemu-system-i386 -drive format=raw,file=boot.bin

