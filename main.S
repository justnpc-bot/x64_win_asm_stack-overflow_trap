.global main

.section .data
hi: .asciz "Hi\n"
hi_len=.-hi

.section .bss
.align 8
.lcomm hStdOut, 8

.section .text
main:
	push %rbp
	mov %rsp, %rbp
	sub $0x20, %rsp

	mov $-11, %rcx
	call GetStdHandle
	mov %rax, hStdOut(%rip)

	xor %r12, %r12
	call trap

	xor %eax, %eax
	call ExitProcess

	pop %rbp
	mov %rbp, %rsp

trap:
	push %rbp
	mov %rsp, %rbp
	sub $0x40, %rsp

	mov hStdOut(%rip), %rcx
	lea hi(%rip), %rdx
	mov $hi_len, %r8
	xor %r9, %r9
	call WriteFile

	call trap

	mov %rbp, %rsp
	pop %rbp
	ret
