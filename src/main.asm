bits 64

%include "famine.inc"
%define RESV_stack   0x400 ; 1024

global _start

struc dirent64
	.d_ino:      resq 1 ; +0
	.d_off:      resq 1 ; +8
	.d_reclen:   resw 1 ; +16
	.d_type:     resb 1 ; +18
	.d_name:            ; +19
endstruc

section .bss
filepath    resb 0x1000
cwdpath     resb 0x1000

section .text

process_root:
	;; r12: cwd fd
	mov rax, SYS_write
	mov rdi, 1
	lea rsi, [rel cwdpath]
	mov rdx, [rel cwdpathsize]
	syscall
	call .print_n

	mov rax, SYS_open
	lea rdi, [rel cwdpath]
	mov rsi, O_DIRECTORY 
	mov rdx, 0
	syscall
	cmp rax, 0
	jl .custom_ret

	mov r12, rax
	push qword r12

	.ents_read:
		;; r13: ents length
		pop qword r12
		mov rax, SYS_getdents64
		mov rdi, r12
		mov rsi, rsp
		add rsi, 0x8 ; ret

		mov rdx, RESV_stack
		syscall
		cmp rax, 0
		jle .custom_ret
		
		mov r13, rax
		mov rcx, 0
		push qword r12
		.process_ents:
			;; r14: current ents
			;; rcx: counter
			mov r14, rsp
			add r14, 0x10 ; r12+ret
			;;
			add r14, rcx
			push qword r13
			push qword rcx

			;; eliminate "."
			lea rsi, [r14+dirent64.d_name]
			lea rdi, [rel cdir]
			mov rdx, 1
			call ft_strcmp
			cmp rax, 0
			je .process_ents_end

			;; eliminate ".."
			lea rsi, [r14+dirent64.d_name]
			lea rdi, [rel pdir]
			mov rdx, 2
			call ft_strcmp
			cmp rax, 0
			je .process_ents_end
			
			cmp byte [r14+dirent64.d_type], DT_REG
			je .pre_process_file

			cmp byte [r14+dirent64.d_type], DT_DIR
			je .branch_it

			.process_ents_end:
				pop qword rcx
				pop qword r13
				movzx rax, word [r14+dirent64.d_reclen]
				add rcx, rax
				cmp rcx, r13
				jl .process_ents
	
		jmp .ents_read
			

	.custom_ret:
		pop qword rdx
		jmp rdx
	
	.branch_it:
		;;;
		lea rsi, [rel cwdpath]
		add rsi, [rel cwdpathsize]
		lea rdi, [r14+dirent64.d_name]
		call ft_strlen
		mov rdx, rax
		add [rel cwdpathsize], rdx
		call ft_memcpy
		lea rax, [rel cwdpath]
		add rax, [rel cwdpathsize]
		mov [rax], byte 0x2f; /
		add [rel cwdpathsize], byte 0x1

		push qword r14

		sub rsp, RESV_stack
		call process_root
		add rsp, RESV_stack

		pop qword r14

		lea rdi, [r14+dirent64.d_name]
		call ft_strlen
		add rax, 0x1
		lea rsi, [rel cwdpath]
		add rsi, [rel cwdpathsize]
		sub rsi, rax
		mov rdx, rax
		sub [rel cwdpathsize], rax
		call ft_memset

		jmp .process_ents_end

	.pre_process_file:
		lea rsi, [rel filepath]
		lea rdi, [rel cwdpath]
		mov rdx, [rel cwdpathsize]
		mov [rel filepathsize], rdx
		call ft_memcpy
		lea rdi, [r14+dirent64.d_name]
		call ft_strlen
		add [rel filepathsize], rax
		lea rsi, [rel filepath]
		add rsi, [rel cwdpathsize]
		lea rdi, [r14+dirent64.d_name]
		mov rdx, rax
		call ft_memcpy

		mov rax, SYS_write
		mov rdi, 1
		lea rsi, [rel filepath]
		mov rdx, [rel filepathsize]
		syscall
		call .print_n
		
		;; CALL PROCESS FILES

		lea rsi, [rel filepath]
		mov rdx, [rel filepathsize]
		mov qword [rel filepathsize], qword 0x0
		call ft_memset
		jmp .process_ents_end

	.print_n:
		mov rax, SYS_write
		mov rdi, 1
		lea rsi, [rel nl]
		mov rdx, 1
		syscall
		ret

section .data
cwdpathsize:    dq 0
filepathsize:   dq 0
cdir:           db ".", 0x0
pdir:           db "..", 0x0
nl:             db 0xa

section .text

_start:
	sub rsp, 0x8
	push rdx
	push rdi
	push rsi
	push rcx
	push rbx

	lea rbx, [rel rootdir1]
	.pre_process_dir:
		mov rdi, rbx
		call ft_strlen

		cmp rax, 0
		jle .exit

		cmp rax, 0x1000
		jge .exit

		mov [rel cwdpathsize], rax
	
		mov rdi, rbx
		lea rsi, [rel cwdpath]
		mov rdx, [rel cwdpathsize]
		call ft_memcpy

		sub rsp, RESV_stack
		call process_root
		add rsp, RESV_stack
		
	
	.exit:
		cmp qword [rel original_entry], 0
		je .exit_bare
		jmp .exit_within

	.exit_within:
		mov rax, qword [rel original_entry]
		mov qword [rsp + 40], rax 

		pop rbx
		pop rcx
		pop rsi
		pop rdi
		pop rdx
		ret

	.exit_bare:
		mov rax, SYS_exit 
		mov rdi, 0
		syscall


section .rodata
rootdir1:         db "/tmp/test1/", 0x0
rootdir2:         db "/tmp/test2/", 0x0

section .data
original_entry:   dq 0 ; 0(bare), x(whitin)
key:              dd 0, 0, 0, 0
