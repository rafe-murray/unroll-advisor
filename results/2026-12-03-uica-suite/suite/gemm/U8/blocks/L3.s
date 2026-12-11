vmulpd	-992(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-960(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-928(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-896(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -992(%rcx,%r10,8)
vmovupd	%ymm3, -960(%rcx,%r10,8)
vmovupd	%ymm4, -928(%rcx,%r10,8)
vmovupd	%ymm5, -896(%rcx,%r10,8)
vmulpd	-864(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-832(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-800(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-768(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -864(%rcx,%r10,8)
vmovupd	%ymm3, -832(%rcx,%r10,8)
vmovupd	%ymm4, -800(%rcx,%r10,8)
vmovupd	%ymm5, -768(%rcx,%r10,8)
vmulpd	-736(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-704(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-672(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-640(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -736(%rcx,%r10,8)
vmovupd	%ymm3, -704(%rcx,%r10,8)
vmovupd	%ymm4, -672(%rcx,%r10,8)
vmovupd	%ymm5, -640(%rcx,%r10,8)
vmulpd	-608(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-576(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-544(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-512(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -608(%rcx,%r10,8)
vmovupd	%ymm3, -576(%rcx,%r10,8)
vmovupd	%ymm4, -544(%rcx,%r10,8)
vmovupd	%ymm5, -512(%rcx,%r10,8)
cmpq	$1024, %r10
je	LBB0_19
vmulpd	-480(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-448(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-416(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-384(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -480(%rcx,%r10,8)
vmovupd	%ymm3, -448(%rcx,%r10,8)
vmovupd	%ymm4, -416(%rcx,%r10,8)
vmovupd	%ymm5, -384(%rcx,%r10,8)
vmulpd	-352(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-320(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-288(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-256(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -352(%rcx,%r10,8)
vmovupd	%ymm3, -320(%rcx,%r10,8)
vmovupd	%ymm4, -288(%rcx,%r10,8)
vmovupd	%ymm5, -256(%rcx,%r10,8)
vmulpd	-224(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-192(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-160(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-128(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -224(%rcx,%r10,8)
vmovupd	%ymm3, -192(%rcx,%r10,8)
vmovupd	%ymm4, -160(%rcx,%r10,8)
vmovupd	%ymm5, -128(%rcx,%r10,8)
vmulpd	-96(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-64(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-32(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -96(%rcx,%r10,8)
vmovupd	%ymm3, -64(%rcx,%r10,8)
vmovupd	%ymm4, -32(%rcx,%r10,8)
vmovupd	%ymm5, (%rcx,%r10,8)
subq	$-128, %r10
jmp	LBB0_17
