vmovups	-480(%rsi,%r12,4), %ymm6
vmovups	-448(%rsi,%r12,4), %ymm7
vmovups	-416(%rsi,%r12,4), %ymm8
vmovups	-384(%rsi,%r12,4), %ymm9
vaddps	-480(%rdi,%r12,4), %ymm6, %ymm6
vaddps	-448(%rdi,%r12,4), %ymm7, %ymm7
vaddps	-416(%rdi,%r12,4), %ymm8, %ymm8
vaddps	-384(%rdi,%r12,4), %ymm9, %ymm9
vmovups	%ymm6, -480(%r8,%r12,4)
vmovups	%ymm7, -448(%r8,%r12,4)
vmovups	%ymm8, -416(%r8,%r12,4)
vmovups	%ymm9, -384(%r8,%r12,4)
vmovups	-352(%rsi,%r12,4), %ymm6
vmovups	-320(%rsi,%r12,4), %ymm7
vmovups	-288(%rsi,%r12,4), %ymm8
vmovups	-256(%rsi,%r12,4), %ymm9
vaddps	-352(%rdi,%r12,4), %ymm6, %ymm6
vaddps	-320(%rdi,%r12,4), %ymm7, %ymm7
vaddps	-288(%rdi,%r12,4), %ymm8, %ymm8
vaddps	-256(%rdi,%r12,4), %ymm9, %ymm9
vmovups	%ymm6, -352(%r8,%r12,4)
vmovups	%ymm7, -320(%r8,%r12,4)
vmovups	%ymm8, -288(%r8,%r12,4)
vmovups	%ymm9, -256(%r8,%r12,4)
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
cmpq	$2048, %r12
je	LBB0_18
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
subq	$-128, %r12
jmp	LBB0_16
