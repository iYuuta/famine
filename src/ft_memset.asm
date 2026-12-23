bits 64

section .text
global ft_memset

ft_memset:

	;; rsi: dest
	;; rdx: count

	mov rcx, 0
	.loop:
		mov byte [rsi+rcx], 0 

		inc rcx
		cmp rcx, rdx
		jne .loop
	
	.done:
		ret
