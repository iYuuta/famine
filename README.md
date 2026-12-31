# Famine



![N|Solid](https://commons.wikimedia.org/wiki/Special:FilePath/George_Frederic_Watts_(1817-1904)_-_Irish_Famine_-_COMWG_132_-_Watts_Gallery.jpg?width=1200)
<sub>           The Irish Famine in Ireland 1845–1852, caused by the Phytophthora <b>infestans</b> oomycete, depicted in a painting by by George Frederic Watts.</sub>


<sub>README style inspired from [P3enguin](https://github.com/P3enguin/Pestilence).</sub>
---

## About

**Famine** is a self-contained ELF infector written entirely in x86-64 assembly.

The project explores low-level Linux internals and the ELF executable format through the development of a standalone program capable of replicating its own code into eligible ELF binaries.

Famine recursively traverses the filesystem, searching for executable ELF files to infect. Rather than relying on an external payload or companion executable, it carries its own code and embeds its body directly into the target binaries.

When an infected executable is launched, the embedded code executes first before transferring control back to the host program's original entry point, allowing the original program to continue its execution.

The project explores concepts such as:

- ELF headers and program headers.
- Executable memory layout and virtual addresses.
- Entry-point redirection and execution flow.
- Linux system calls and filesystem traversal.
- Binary modification and self-replication.
- Position-independent assembly and standalone executable code.

## Disclaimer

This project is intended strictly for educational purposes, particularly for exploring low-level programming, ELF binaries, assembly, and operating-system internals.

The software is provided as-is and should only be tested in an isolated virtual machine and controlled environment.

The author does not encourage or condone using this project on systems or files without explicit authorization. Use it at your own risk.

## Resources

### Linux & System Calls

- [syscall.sh — Linux x86-64 system calls](https://syscall.sh/x64/)
- [Linux man-pages](https://man7.org/linux/man-pages/)

### ELF & Executables

- [OSDev — ELF](https://wiki.osdev.org/ELF)
- [System V ABI — AMD64 Architecture Processor Supplement](https://gitlab.com/x86-psABIs/x86-64-ABI)

### x86-64 Assembly

- [Assembly Registers in 64-bit Architecture](https://www.w3tutorials.net/blog/assembly-registers-in-64-bit-architecture/)
