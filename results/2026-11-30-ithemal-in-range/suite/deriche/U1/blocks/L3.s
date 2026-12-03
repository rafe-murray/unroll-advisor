vmovups	-96(%r8,%r12,4), %ymm6
vmovups	-64(%r8,%r12,4), %ymm7
vmovups	-32(%r8,%r12,4), %ymm8
vmovups	(%r8,%r12,4), %ymm9
vaddps	-96(%rdi,%r12,4), %ymm6, %ymm6
vaddps	-64(%rdi,%r12,4), %ymm7, %ymm7
vaddps	-32(%rdi,%r12,4), %ymm8, %ymm8
vaddps	(%rdi,%r12,4), %ymm9, %ymm9
vmovups	%ymm6, -96(%rsi,%r12,4)
vmovups	%ymm7, -64(%rsi,%r12,4)
vmovups	%ymm8, -32(%rsi,%r12,4)
vmovups	%ymm9, (%rsi,%r12,4)
addq	$32, %r12
cmpq	$2144, %r12
jne	LBB0_21
