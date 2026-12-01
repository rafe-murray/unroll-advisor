vmulpd	(%rsi,%r9,8), %ymm6, %ymm7
vmovupd	%ymm7, (%rsi,%r9,8)
addq	$4, %r9
cmpq	%r9, %rdi
jne	LBB0_23
