vmovups	-224(%rsi,%r12,4), %ymm6
vmovups	-192(%rsi,%r12,4), %ymm7
vmovups	-160(%rsi,%r12,4), %ymm8
vmovups	-128(%rsi,%r12,4), %ymm9
vaddps	-224(%rdi,%r12,4), %ymm6, %ymm6
vaddps	-192(%rdi,%r12,4), %ymm7, %ymm7
vaddps	-160(%rdi,%r12,4), %ymm8, %ymm8
vaddps	-128(%rdi,%r12,4), %ymm9, %ymm9
vmovups	%ymm6, -224(%r8,%r12,4)
vmovups	%ymm7, -192(%r8,%r12,4)
vmovups	%ymm8, -160(%r8,%r12,4)
vmovups	%ymm9, -128(%r8,%r12,4)
cmpq	$2112, %r12
je	LBB0_21
vmovups	-96(%rsi,%r12,4), %ymm6
vmovups	-64(%rsi,%r12,4), %ymm7
vmovups	-32(%rsi,%r12,4), %ymm8
vmovups	(%rsi,%r12,4), %ymm9
vaddps	-96(%rdi,%r12,4), %ymm6, %ymm6
vaddps	-64(%rdi,%r12,4), %ymm7, %ymm7
vaddps	-32(%rdi,%r12,4), %ymm8, %ymm8
vaddps	(%rdi,%r12,4), %ymm9, %ymm9
vmovups	%ymm6, -96(%r8,%r12,4)
vmovups	%ymm7, -64(%r8,%r12,4)
vmovups	%ymm8, -32(%r8,%r12,4)
vmovups	%ymm9, (%r8,%r12,4)
addq	$64, %r12
jmp	LBB0_19
