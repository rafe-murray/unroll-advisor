vmovupd	-992(%rdx,%rsi,8), %ymm0
vmovupd	-960(%rdx,%rsi,8), %ymm1
vmovupd	-928(%rdx,%rsi,8), %ymm2
vmovupd	-896(%rdx,%rsi,8), %ymm3
vsubpd	-992(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-960(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-928(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-896(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -992(%rdx,%rsi,8)
vmovupd	%ymm1, -960(%rdx,%rsi,8)
vmovupd	%ymm2, -928(%rdx,%rsi,8)
vmovupd	%ymm3, -896(%rdx,%rsi,8)
vmovupd	-864(%rdx,%rsi,8), %ymm0
vmovupd	-832(%rdx,%rsi,8), %ymm1
vmovupd	-800(%rdx,%rsi,8), %ymm2
vmovupd	-768(%rdx,%rsi,8), %ymm3
vsubpd	-864(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-832(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-800(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-768(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -864(%rdx,%rsi,8)
vmovupd	%ymm1, -832(%rdx,%rsi,8)
vmovupd	%ymm2, -800(%rdx,%rsi,8)
vmovupd	%ymm3, -768(%rdx,%rsi,8)
vmovupd	-736(%rdx,%rsi,8), %ymm0
vmovupd	-704(%rdx,%rsi,8), %ymm1
vmovupd	-672(%rdx,%rsi,8), %ymm2
vmovupd	-640(%rdx,%rsi,8), %ymm3
vsubpd	-736(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-704(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-672(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-640(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -736(%rdx,%rsi,8)
vmovupd	%ymm1, -704(%rdx,%rsi,8)
vmovupd	%ymm2, -672(%rdx,%rsi,8)
vmovupd	%ymm3, -640(%rdx,%rsi,8)
cmpq	$1276, %rsi
je	LBB0_16
vmovupd	-608(%rdx,%rsi,8), %ymm0
vmovupd	-576(%rdx,%rsi,8), %ymm1
vmovupd	-544(%rdx,%rsi,8), %ymm2
vmovupd	-512(%rdx,%rsi,8), %ymm3
vsubpd	-608(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-576(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-544(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-512(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -608(%rdx,%rsi,8)
vmovupd	%ymm1, -576(%rdx,%rsi,8)
vmovupd	%ymm2, -544(%rdx,%rsi,8)
vmovupd	%ymm3, -512(%rdx,%rsi,8)
vmovupd	-480(%rdx,%rsi,8), %ymm0
vmovupd	-448(%rdx,%rsi,8), %ymm1
vmovupd	-416(%rdx,%rsi,8), %ymm2
vmovupd	-384(%rdx,%rsi,8), %ymm3
vsubpd	-480(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-448(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-416(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-384(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -480(%rdx,%rsi,8)
vmovupd	%ymm1, -448(%rdx,%rsi,8)
vmovupd	%ymm2, -416(%rdx,%rsi,8)
vmovupd	%ymm3, -384(%rdx,%rsi,8)
vmovupd	-352(%rdx,%rsi,8), %ymm0
vmovupd	-320(%rdx,%rsi,8), %ymm1
vmovupd	-288(%rdx,%rsi,8), %ymm2
vmovupd	-256(%rdx,%rsi,8), %ymm3
vsubpd	-352(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-320(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-288(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-256(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -352(%rdx,%rsi,8)
vmovupd	%ymm1, -320(%rdx,%rsi,8)
vmovupd	%ymm2, -288(%rdx,%rsi,8)
vmovupd	%ymm3, -256(%rdx,%rsi,8)
vmovupd	-224(%rdx,%rsi,8), %ymm0
vmovupd	-192(%rdx,%rsi,8), %ymm1
vmovupd	-160(%rdx,%rsi,8), %ymm2
vmovupd	-128(%rdx,%rsi,8), %ymm3
vsubpd	-224(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-192(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-160(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-128(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -224(%rdx,%rsi,8)
vmovupd	%ymm1, -192(%rdx,%rsi,8)
vmovupd	%ymm2, -160(%rdx,%rsi,8)
vmovupd	%ymm3, -128(%rdx,%rsi,8)
vmovupd	-96(%rdx,%rsi,8), %ymm0
vmovupd	-64(%rdx,%rsi,8), %ymm1
vmovupd	-32(%rdx,%rsi,8), %ymm2
vmovupd	(%rdx,%rsi,8), %ymm3
vsubpd	-96(%r15,%rsi,8), %ymm0, %ymm0
vsubpd	-64(%r15,%rsi,8), %ymm1, %ymm1
vsubpd	-32(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm0, -96(%rdx,%rsi,8)
vmovupd	%ymm1, -64(%rdx,%rsi,8)
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
subq	$-128, %rsi
jmp	LBB0_12
