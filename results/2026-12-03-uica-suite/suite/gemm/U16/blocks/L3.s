vmulpd	-2016(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1984(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1952(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1920(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -2016(%rcx,%r14,8)
vmovupd	%ymm3, -1984(%rcx,%r14,8)
vmovupd	%ymm4, -1952(%rcx,%r14,8)
vmovupd	%ymm5, -1920(%rcx,%r14,8)
vmulpd	-1888(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1856(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1824(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1792(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1888(%rcx,%r14,8)
vmovupd	%ymm3, -1856(%rcx,%r14,8)
vmovupd	%ymm4, -1824(%rcx,%r14,8)
vmovupd	%ymm5, -1792(%rcx,%r14,8)
vmulpd	-1760(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1728(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1696(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1664(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1760(%rcx,%r14,8)
vmovupd	%ymm3, -1728(%rcx,%r14,8)
vmovupd	%ymm4, -1696(%rcx,%r14,8)
vmovupd	%ymm5, -1664(%rcx,%r14,8)
vmulpd	-1632(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1600(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1568(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1536(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1632(%rcx,%r14,8)
vmovupd	%ymm3, -1600(%rcx,%r14,8)
vmovupd	%ymm4, -1568(%rcx,%r14,8)
vmovupd	%ymm5, -1536(%rcx,%r14,8)
cmpq	$1024, %r14
je	LBB0_19
vmulpd	-1504(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1472(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1440(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1408(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1504(%rcx,%r14,8)
vmovupd	%ymm3, -1472(%rcx,%r14,8)
vmovupd	%ymm4, -1440(%rcx,%r14,8)
vmovupd	%ymm5, -1408(%rcx,%r14,8)
vmulpd	-1376(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1344(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1312(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1280(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1376(%rcx,%r14,8)
vmovupd	%ymm3, -1344(%rcx,%r14,8)
vmovupd	%ymm4, -1312(%rcx,%r14,8)
vmovupd	%ymm5, -1280(%rcx,%r14,8)
vmulpd	-1248(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1216(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1184(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1152(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1248(%rcx,%r14,8)
vmovupd	%ymm3, -1216(%rcx,%r14,8)
vmovupd	%ymm4, -1184(%rcx,%r14,8)
vmovupd	%ymm5, -1152(%rcx,%r14,8)
vmulpd	-1120(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-1088(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-1056(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-1024(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -1120(%rcx,%r14,8)
vmovupd	%ymm3, -1088(%rcx,%r14,8)
vmovupd	%ymm4, -1056(%rcx,%r14,8)
vmovupd	%ymm5, -1024(%rcx,%r14,8)
vmulpd	-992(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-960(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-928(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-896(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -992(%rcx,%r14,8)
vmovupd	%ymm3, -960(%rcx,%r14,8)
vmovupd	%ymm4, -928(%rcx,%r14,8)
vmovupd	%ymm5, -896(%rcx,%r14,8)
vmulpd	-864(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-832(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-800(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-768(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -864(%rcx,%r14,8)
vmovupd	%ymm3, -832(%rcx,%r14,8)
vmovupd	%ymm4, -800(%rcx,%r14,8)
vmovupd	%ymm5, -768(%rcx,%r14,8)
vmulpd	-736(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-704(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-672(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-640(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -736(%rcx,%r14,8)
vmovupd	%ymm3, -704(%rcx,%r14,8)
vmovupd	%ymm4, -672(%rcx,%r14,8)
vmovupd	%ymm5, -640(%rcx,%r14,8)
vmulpd	-608(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-576(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-544(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-512(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -608(%rcx,%r14,8)
vmovupd	%ymm3, -576(%rcx,%r14,8)
vmovupd	%ymm4, -544(%rcx,%r14,8)
vmovupd	%ymm5, -512(%rcx,%r14,8)
vmulpd	-480(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-448(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-416(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-384(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -480(%rcx,%r14,8)
vmovupd	%ymm3, -448(%rcx,%r14,8)
vmovupd	%ymm4, -416(%rcx,%r14,8)
vmovupd	%ymm5, -384(%rcx,%r14,8)
vmulpd	-352(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-320(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-288(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-256(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -352(%rcx,%r14,8)
vmovupd	%ymm3, -320(%rcx,%r14,8)
vmovupd	%ymm4, -288(%rcx,%r14,8)
vmovupd	%ymm5, -256(%rcx,%r14,8)
vmulpd	-224(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-192(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-160(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	-128(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -224(%rcx,%r14,8)
vmovupd	%ymm3, -192(%rcx,%r14,8)
vmovupd	%ymm4, -160(%rcx,%r14,8)
vmovupd	%ymm5, -128(%rcx,%r14,8)
vmulpd	-96(%rcx,%r14,8), %ymm0, %ymm2
vmulpd	-64(%rcx,%r14,8), %ymm0, %ymm3
vmulpd	-32(%rcx,%r14,8), %ymm0, %ymm4
vmulpd	(%rcx,%r14,8), %ymm0, %ymm5
vmovupd	%ymm2, -96(%rcx,%r14,8)
vmovupd	%ymm3, -64(%rcx,%r14,8)
vmovupd	%ymm4, -32(%rcx,%r14,8)
vmovupd	%ymm5, (%rcx,%r14,8)
addq	$256, %r14
jmp	LBB0_17
