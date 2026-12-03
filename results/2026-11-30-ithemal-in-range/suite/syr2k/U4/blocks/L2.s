vmulpd	-480(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-448(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-416(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-384(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -480(%rax,%rdx,8)
vmovupd	%ymm11, -448(%rax,%rdx,8)
vmovupd	%ymm12, -416(%rax,%rdx,8)
vmovupd	%ymm13, -384(%rax,%rdx,8)
vmulpd	-352(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-320(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-288(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-256(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -352(%rax,%rdx,8)
vmovupd	%ymm11, -320(%rax,%rdx,8)
vmovupd	%ymm12, -288(%rax,%rdx,8)
vmovupd	%ymm13, -256(%rax,%rdx,8)
vmulpd	-224(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-192(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-160(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-128(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -224(%rax,%rdx,8)
vmovupd	%ymm11, -192(%rax,%rdx,8)
vmovupd	%ymm12, -160(%rax,%rdx,8)
vmovupd	%ymm13, -128(%rax,%rdx,8)
vmulpd	-96(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-64(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-32(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -96(%rax,%rdx,8)
vmovupd	%ymm11, -64(%rax,%rdx,8)
vmovupd	%ymm12, -32(%rax,%rdx,8)
vmovupd	%ymm13, (%rax,%rdx,8)
addq	$64, %rdx
addq	$-4, %r8
jne	LBB0_21
