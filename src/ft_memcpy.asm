bits 64

section .text
global ft_memcpy 

ft_memcpy:

	;; rsi: dest
	;; rdi: src
	;; rdx: count

	mov rcx, 0
	.loop:
		mov al, byte [rdi+rcx]
		mov byte [rsi+rcx], al

		inc rcx
		cmp rcx, rdx
		jne .loop
	
	.done:
		ret
