vmulpd	-96(%rax,%r9,8), %ymm6, %ymm7
vmulpd	-64(%rax,%r9,8), %ymm6, %ymm8
vmulpd	-32(%rax,%r9,8), %ymm6, %ymm9
vmulpd	(%rax,%r9,8), %ymm6, %ymm10
vmovupd	%ymm7, -96(%rax,%r9,8)
vmovupd	%ymm8, -64(%rax,%r9,8)
vmovupd	%ymm9, -32(%rax,%r9,8)
vmovupd	%ymm10, (%rax,%r9,8)
addq	$16, %r9
cmpq	%r9, %r8
jne	LBB0_19
