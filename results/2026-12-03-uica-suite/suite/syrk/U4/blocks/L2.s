vmulpd	-480(%rax,%rcx,8), %ymm6, %ymm7
vmulpd	-448(%rax,%rcx,8), %ymm6, %ymm8
vmulpd	-416(%rax,%rcx,8), %ymm6, %ymm9
vmulpd	-384(%rax,%rcx,8), %ymm6, %ymm10
vmovupd	%ymm7, -480(%rax,%rcx,8)
vmovupd	%ymm8, -448(%rax,%rcx,8)
vmovupd	%ymm9, -416(%rax,%rcx,8)
vmovupd	%ymm10, -384(%rax,%rcx,8)
vmulpd	-352(%rax,%rcx,8), %ymm6, %ymm7
vmulpd	-320(%rax,%rcx,8), %ymm6, %ymm8
vmulpd	-288(%rax,%rcx,8), %ymm6, %ymm9
vmulpd	-256(%rax,%rcx,8), %ymm6, %ymm10
vmovupd	%ymm7, -352(%rax,%rcx,8)
vmovupd	%ymm8, -320(%rax,%rcx,8)
vmovupd	%ymm9, -288(%rax,%rcx,8)
vmovupd	%ymm10, -256(%rax,%rcx,8)
vmulpd	-224(%rax,%rcx,8), %ymm6, %ymm7
vmulpd	-192(%rax,%rcx,8), %ymm6, %ymm8
vmulpd	-160(%rax,%rcx,8), %ymm6, %ymm9
vmulpd	-128(%rax,%rcx,8), %ymm6, %ymm10
vmovupd	%ymm7, -224(%rax,%rcx,8)
vmovupd	%ymm8, -192(%rax,%rcx,8)
vmovupd	%ymm9, -160(%rax,%rcx,8)
vmovupd	%ymm10, -128(%rax,%rcx,8)
vmulpd	-96(%rax,%rcx,8), %ymm6, %ymm7
vmulpd	-64(%rax,%rcx,8), %ymm6, %ymm8
vmulpd	-32(%rax,%rcx,8), %ymm6, %ymm9
vmulpd	(%rax,%rcx,8), %ymm6, %ymm10
vmovupd	%ymm7, -96(%rax,%rcx,8)
vmovupd	%ymm8, -64(%rax,%rcx,8)
vmovupd	%ymm9, -32(%rax,%rcx,8)
vmovupd	%ymm10, (%rax,%rcx,8)
addq	$64, %rcx
addq	$-4, %rdx
jne	LBB0_18
