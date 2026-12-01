vmovups	-992(%rcx,%r15,4), %ymm0
vmovups	-960(%rcx,%r15,4), %ymm1
vmovups	-928(%rcx,%r15,4), %ymm2
vmovups	-896(%rcx,%r15,4), %ymm3
vaddps	-992(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-960(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-928(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-896(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -992(%rsi,%r15,4)
vmovups	%ymm1, -960(%rsi,%r15,4)
vmovups	%ymm2, -928(%rsi,%r15,4)
vmovups	%ymm3, -896(%rsi,%r15,4)
vmovups	-864(%rcx,%r15,4), %ymm0
vmovups	-832(%rcx,%r15,4), %ymm1
vmovups	-800(%rcx,%r15,4), %ymm2
vmovups	-768(%rcx,%r15,4), %ymm3
vaddps	-864(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-832(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-800(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-768(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -864(%rsi,%r15,4)
vmovups	%ymm1, -832(%rsi,%r15,4)
vmovups	%ymm2, -800(%rsi,%r15,4)
vmovups	%ymm3, -768(%rsi,%r15,4)
vmovups	-736(%rcx,%r15,4), %ymm0
vmovups	-704(%rcx,%r15,4), %ymm1
vmovups	-672(%rcx,%r15,4), %ymm2
vmovups	-640(%rcx,%r15,4), %ymm3
vaddps	-736(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-704(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-672(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-640(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -736(%rsi,%r15,4)
vmovups	%ymm1, -704(%rsi,%r15,4)
vmovups	%ymm2, -672(%rsi,%r15,4)
vmovups	%ymm3, -640(%rsi,%r15,4)
cmpq	$2048, %r15
je	LBB0_35
vmovups	-608(%rcx,%r15,4), %ymm0
vmovups	-576(%rcx,%r15,4), %ymm1
vmovups	-544(%rcx,%r15,4), %ymm2
vmovups	-512(%rcx,%r15,4), %ymm3
vaddps	-608(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-576(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-544(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-512(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -608(%rsi,%r15,4)
vmovups	%ymm1, -576(%rsi,%r15,4)
vmovups	%ymm2, -544(%rsi,%r15,4)
vmovups	%ymm3, -512(%rsi,%r15,4)
vmovups	-480(%rcx,%r15,4), %ymm0
vmovups	-448(%rcx,%r15,4), %ymm1
vmovups	-416(%rcx,%r15,4), %ymm2
vmovups	-384(%rcx,%r15,4), %ymm3
vaddps	-480(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-448(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-416(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-384(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -480(%rsi,%r15,4)
vmovups	%ymm1, -448(%rsi,%r15,4)
vmovups	%ymm2, -416(%rsi,%r15,4)
vmovups	%ymm3, -384(%rsi,%r15,4)
vmovups	-352(%rcx,%r15,4), %ymm0
vmovups	-320(%rcx,%r15,4), %ymm1
vmovups	-288(%rcx,%r15,4), %ymm2
vmovups	-256(%rcx,%r15,4), %ymm3
vaddps	-352(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-320(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-288(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-256(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -352(%rsi,%r15,4)
vmovups	%ymm1, -320(%rsi,%r15,4)
vmovups	%ymm2, -288(%rsi,%r15,4)
vmovups	%ymm3, -256(%rsi,%r15,4)
vmovups	-224(%rcx,%r15,4), %ymm0
vmovups	-192(%rcx,%r15,4), %ymm1
vmovups	-160(%rcx,%r15,4), %ymm2
vmovups	-128(%rcx,%r15,4), %ymm3
vaddps	-224(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-192(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-160(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-128(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -224(%rsi,%r15,4)
vmovups	%ymm1, -192(%rsi,%r15,4)
vmovups	%ymm2, -160(%rsi,%r15,4)
vmovups	%ymm3, -128(%rsi,%r15,4)
vmovups	-96(%rcx,%r15,4), %ymm0
vmovups	-64(%rcx,%r15,4), %ymm1
vmovups	-32(%rcx,%r15,4), %ymm2
vmovups	(%rcx,%r15,4), %ymm3
vaddps	-96(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-64(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-32(%rdx,%r15,4), %ymm2, %ymm2
vaddps	(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -96(%rsi,%r15,4)
vmovups	%ymm1, -64(%rsi,%r15,4)
vmovups	%ymm2, -32(%rsi,%r15,4)
vmovups	%ymm3, (%rsi,%r15,4)
addq	$256, %r15
jmp	LBB0_33
