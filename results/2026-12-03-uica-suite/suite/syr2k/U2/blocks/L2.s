vmulpd	-224(%rax,%rcx,8), %ymm9, %ymm10
vmulpd	-192(%rax,%rcx,8), %ymm9, %ymm11
vmulpd	-160(%rax,%rcx,8), %ymm9, %ymm12
vmulpd	-128(%rax,%rcx,8), %ymm9, %ymm13
vmovupd	%ymm10, -224(%rax,%rcx,8)
vmovupd	%ymm11, -192(%rax,%rcx,8)
vmovupd	%ymm12, -160(%rax,%rcx,8)
vmovupd	%ymm13, -128(%rax,%rcx,8)
vmulpd	-96(%rax,%rcx,8), %ymm9, %ymm10
vmulpd	-64(%rax,%rcx,8), %ymm9, %ymm11
vmulpd	-32(%rax,%rcx,8), %ymm9, %ymm12
vmulpd	(%rax,%rcx,8), %ymm9, %ymm13
vmovupd	%ymm10, -96(%rax,%rcx,8)
vmovupd	%ymm11, -64(%rax,%rcx,8)
vmovupd	%ymm12, -32(%rax,%rcx,8)
vmovupd	%ymm13, (%rax,%rcx,8)
addq	$32, %rcx
addq	$-2, %rdi
jne	LBB0_20
