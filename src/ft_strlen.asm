bits 64
global ft_strlen

section .text

ft_strlen:
	mov rax, 0x0
	.loop:
		cmp byte [rdi+rax], 0x0
		je .done

		inc rax
		jmp .loop
	
	.done:
		ret
