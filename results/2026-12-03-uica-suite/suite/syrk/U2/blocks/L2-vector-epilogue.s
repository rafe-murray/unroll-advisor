vmulpd	(%rdi,%rsi,8), %ymm6, %ymm7
vmovupd	%ymm7, (%rdi,%rsi,8)
addq	$4, %rsi
cmpq	%rsi, %r8
jne	LBB0_23
