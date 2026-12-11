vmulpd	-96(%rax,%r9,8), %ymm9, %ymm10
vmulpd	-64(%rax,%r9,8), %ymm9, %ymm11
vmulpd	-32(%rax,%r9,8), %ymm9, %ymm12
vmulpd	(%rax,%r9,8), %ymm9, %ymm13
vmovupd	%ymm10, -96(%rax,%r9,8)
vmovupd	%ymm11, -64(%rax,%r9,8)
vmovupd	%ymm12, -32(%rax,%r9,8)
vmovupd	%ymm13, (%rax,%r9,8)
addq	$16, %r9
cmpq	%r9, %rdx
jne	LBB0_20
