bits 64
%include "famine.inc"
global _start

section .text

_start:
	sub rsp, 0x8
	push rdx
	push rdi
	push rsi
	push rcx
	push rbx

	;lea rdi, [rel rootdir1]
	;lea rsi, [rel rootdir2]
	;mov rdx, 10
	;call ft_strcmp
	;cmp rax, 0
	;je .print_equal

	lea rbx, [rel rootdir1]
	.main_loop:
		mov rax, 0x1
		mov rdi, 1
		mov rsi, rbx
		mov rdx, 10
		syscall
		
		lea rcx, [rel rootdir1]
		cmp rbx, rcx 
		lea rbx, [rel rootdir2]
		je .main_loop
		
	
	jmp .exit_bare
	.exit_within:
		mov qword [rsp + 40], rax

		pop rbx
		pop rcx
		pop rsi
		pop rdi
		pop rdx
		ret

	.exit_bare:
		mov rax, 0x3c ;exit(60)
		mov rdi, 0
		syscall

	.exit_err:
		mov rax, 0x3c
		mov rdi, 1
		syscall

	.print_equal:
		mov rax, 0x1
		mov rdi, 1
		lea rsi, [rel equaaal]
		mov rdx, 7
		syscall
		jmp .exit_bare

section .bss
filepath    resb 1024
cwdpath     resb 1024

section .rodata
op_mode:          db 0 ; 0(bare), 1(within)
rootdir1:         db "/tmp/test1"
rootdir2:         db "/tmp/test2"
equaaal:          db "EQUALL", 0xA

section .data
original_entry:   dq 0
key:              dd 0, 0, 0, 0

