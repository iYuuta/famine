bits 64

section .text
global ft_strcmp 

ft_strcmp:
	mov rcx, 0
	.loop:
		mov r8b, byte [rsi+rcx]
		mov r9b, byte [rdi+rcx]

		cmp r8b, 0
		je .err
		cmp r9b, 0
		je .err

		mov al, r8b
		sub al, r9b	
		cmp al, 0 
		jne .done
	
		inc rcx
		cmp rcx, rdx
		jne .loop
	
	jmp .done
	.err:
		mov rax, 1
		ret
	.done:
		ret
