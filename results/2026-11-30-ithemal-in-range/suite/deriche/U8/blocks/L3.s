vmovups	-992(%rsi,%r13,4), %ymm6
vmovups	-960(%rsi,%r13,4), %ymm7
vmovups	-928(%rsi,%r13,4), %ymm8
vmovups	-896(%rsi,%r13,4), %ymm9
vaddps	-992(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-960(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-928(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-896(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -992(%r8,%r13,4)
vmovups	%ymm7, -960(%r8,%r13,4)
vmovups	%ymm8, -928(%r8,%r13,4)
vmovups	%ymm9, -896(%r8,%r13,4)
vmovups	-864(%rsi,%r13,4), %ymm6
vmovups	-832(%rsi,%r13,4), %ymm7
vmovups	-800(%rsi,%r13,4), %ymm8
vmovups	-768(%rsi,%r13,4), %ymm9
vaddps	-864(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-832(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-800(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-768(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -864(%r8,%r13,4)
vmovups	%ymm7, -832(%r8,%r13,4)
vmovups	%ymm8, -800(%r8,%r13,4)
vmovups	%ymm9, -768(%r8,%r13,4)
vmovups	-736(%rsi,%r13,4), %ymm6
vmovups	-704(%rsi,%r13,4), %ymm7
vmovups	-672(%rsi,%r13,4), %ymm8
vmovups	-640(%rsi,%r13,4), %ymm9
vaddps	-736(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-704(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-672(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-640(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -736(%r8,%r13,4)
vmovups	%ymm7, -704(%r8,%r13,4)
vmovups	%ymm8, -672(%r8,%r13,4)
vmovups	%ymm9, -640(%r8,%r13,4)
cmpq	$2048, %r13
je	LBB0_18
vmovups	-608(%rsi,%r13,4), %ymm6
vmovups	-576(%rsi,%r13,4), %ymm7
vmovups	-544(%rsi,%r13,4), %ymm8
vmovups	-512(%rsi,%r13,4), %ymm9
vaddps	-608(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-576(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-544(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-512(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -608(%r8,%r13,4)
vmovups	%ymm7, -576(%r8,%r13,4)
vmovups	%ymm8, -544(%r8,%r13,4)
vmovups	%ymm9, -512(%r8,%r13,4)
vmovups	-480(%rsi,%r13,4), %ymm6
vmovups	-448(%rsi,%r13,4), %ymm7
vmovups	-416(%rsi,%r13,4), %ymm8
vmovups	-384(%rsi,%r13,4), %ymm9
vaddps	-480(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-448(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-416(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-384(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -480(%r8,%r13,4)
vmovups	%ymm7, -448(%r8,%r13,4)
vmovups	%ymm8, -416(%r8,%r13,4)
vmovups	%ymm9, -384(%r8,%r13,4)
vmovups	-352(%rsi,%r13,4), %ymm6
vmovups	-320(%rsi,%r13,4), %ymm7
vmovups	-288(%rsi,%r13,4), %ymm8
vmovups	-256(%rsi,%r13,4), %ymm9
vaddps	-352(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-320(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-288(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-256(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -352(%r8,%r13,4)
vmovups	%ymm7, -320(%r8,%r13,4)
vmovups	%ymm8, -288(%r8,%r13,4)
vmovups	%ymm9, -256(%r8,%r13,4)
vmovups	-224(%rsi,%r13,4), %ymm6
vmovups	-192(%rsi,%r13,4), %ymm7
vmovups	-160(%rsi,%r13,4), %ymm8
vmovups	-128(%rsi,%r13,4), %ymm9
vaddps	-224(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-192(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-160(%rdi,%r13,4), %ymm8, %ymm8
vaddps	-128(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -224(%r8,%r13,4)
vmovups	%ymm7, -192(%r8,%r13,4)
vmovups	%ymm8, -160(%r8,%r13,4)
vmovups	%ymm9, -128(%r8,%r13,4)
vmovups	-96(%rsi,%r13,4), %ymm6
vmovups	-64(%rsi,%r13,4), %ymm7
vmovups	-32(%rsi,%r13,4), %ymm8
vmovups	(%rsi,%r13,4), %ymm9
vaddps	-96(%rdi,%r13,4), %ymm6, %ymm6
vaddps	-64(%rdi,%r13,4), %ymm7, %ymm7
vaddps	-32(%rdi,%r13,4), %ymm8, %ymm8
vaddps	(%rdi,%r13,4), %ymm9, %ymm9
vmovups	%ymm6, -96(%r8,%r13,4)
vmovups	%ymm7, -64(%r8,%r13,4)
vmovups	%ymm8, -32(%r8,%r13,4)
vmovups	%ymm9, (%r8,%r13,4)
addq	$256, %r13
jmp	LBB0_16
