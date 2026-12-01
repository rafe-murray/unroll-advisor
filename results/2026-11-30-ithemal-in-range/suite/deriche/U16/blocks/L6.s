vmovups	-2016(%rcx,%r15,4), %ymm0
vmovups	-1984(%rcx,%r15,4), %ymm1
vmovups	-1952(%rcx,%r15,4), %ymm2
vmovups	-1920(%rcx,%r15,4), %ymm3
vaddps	-2016(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1984(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1952(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1920(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -2016(%rsi,%r15,4)
vmovups	%ymm1, -1984(%rsi,%r15,4)
vmovups	%ymm2, -1952(%rsi,%r15,4)
vmovups	%ymm3, -1920(%rsi,%r15,4)
vmovups	-1888(%rcx,%r15,4), %ymm0
vmovups	-1856(%rcx,%r15,4), %ymm1
vmovups	-1824(%rcx,%r15,4), %ymm2
vmovups	-1792(%rcx,%r15,4), %ymm3
vaddps	-1888(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1856(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1824(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1792(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1888(%rsi,%r15,4)
vmovups	%ymm1, -1856(%rsi,%r15,4)
vmovups	%ymm2, -1824(%rsi,%r15,4)
vmovups	%ymm3, -1792(%rsi,%r15,4)
vmovups	-1760(%rcx,%r15,4), %ymm0
vmovups	-1728(%rcx,%r15,4), %ymm1
vmovups	-1696(%rcx,%r15,4), %ymm2
vmovups	-1664(%rcx,%r15,4), %ymm3
vaddps	-1760(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1728(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1696(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1664(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1760(%rsi,%r15,4)
vmovups	%ymm1, -1728(%rsi,%r15,4)
vmovups	%ymm2, -1696(%rsi,%r15,4)
vmovups	%ymm3, -1664(%rsi,%r15,4)
cmpq	$2048, %r15
je	LBB0_35
vmovups	-1632(%rcx,%r15,4), %ymm0
vmovups	-1600(%rcx,%r15,4), %ymm1
vmovups	-1568(%rcx,%r15,4), %ymm2
vmovups	-1536(%rcx,%r15,4), %ymm3
vaddps	-1632(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1600(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1568(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1536(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1632(%rsi,%r15,4)
vmovups	%ymm1, -1600(%rsi,%r15,4)
vmovups	%ymm2, -1568(%rsi,%r15,4)
vmovups	%ymm3, -1536(%rsi,%r15,4)
vmovups	-1504(%rcx,%r15,4), %ymm0
vmovups	-1472(%rcx,%r15,4), %ymm1
vmovups	-1440(%rcx,%r15,4), %ymm2
vmovups	-1408(%rcx,%r15,4), %ymm3
vaddps	-1504(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1472(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1440(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1408(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1504(%rsi,%r15,4)
vmovups	%ymm1, -1472(%rsi,%r15,4)
vmovups	%ymm2, -1440(%rsi,%r15,4)
vmovups	%ymm3, -1408(%rsi,%r15,4)
vmovups	-1376(%rcx,%r15,4), %ymm0
vmovups	-1344(%rcx,%r15,4), %ymm1
vmovups	-1312(%rcx,%r15,4), %ymm2
vmovups	-1280(%rcx,%r15,4), %ymm3
vaddps	-1376(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1344(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1312(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1280(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1376(%rsi,%r15,4)
vmovups	%ymm1, -1344(%rsi,%r15,4)
vmovups	%ymm2, -1312(%rsi,%r15,4)
vmovups	%ymm3, -1280(%rsi,%r15,4)
vmovups	-1248(%rcx,%r15,4), %ymm0
vmovups	-1216(%rcx,%r15,4), %ymm1
vmovups	-1184(%rcx,%r15,4), %ymm2
vmovups	-1152(%rcx,%r15,4), %ymm3
vaddps	-1248(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1216(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1184(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1152(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1248(%rsi,%r15,4)
vmovups	%ymm1, -1216(%rsi,%r15,4)
vmovups	%ymm2, -1184(%rsi,%r15,4)
vmovups	%ymm3, -1152(%rsi,%r15,4)
vmovups	-1120(%rcx,%r15,4), %ymm0
vmovups	-1088(%rcx,%r15,4), %ymm1
vmovups	-1056(%rcx,%r15,4), %ymm2
vmovups	-1024(%rcx,%r15,4), %ymm3
vaddps	-1120(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-1088(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-1056(%rdx,%r15,4), %ymm2, %ymm2
vaddps	-1024(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -1120(%rsi,%r15,4)
vmovups	%ymm1, -1088(%rsi,%r15,4)
vmovups	%ymm2, -1056(%rsi,%r15,4)
vmovups	%ymm3, -1024(%rsi,%r15,4)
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
addq	$512, %r15
jmp	LBB0_33
