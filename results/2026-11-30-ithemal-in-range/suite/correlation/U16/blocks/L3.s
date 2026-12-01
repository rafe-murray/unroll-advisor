vmovupd	-992(%rdx,%rsi,8), %ymm2
vmovupd	-960(%rdx,%rsi,8), %ymm3
vmovupd	-928(%rdx,%rsi,8), %ymm4
vmovupd	-896(%rdx,%rsi,8), %ymm5
vsubpd	-992(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-960(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -992(%rdx,%rsi,8)
vmovupd	%ymm3, -960(%rdx,%rsi,8)
vmulpd	-992(%rdi,%rsi,8), %ymm1, %ymm6
vmulpd	-960(%rdi,%rsi,8), %ymm1, %ymm7
vdivpd	%ymm6, %ymm2, %ymm2
vdivpd	%ymm7, %ymm3, %ymm3
vmovupd	%ymm2, -992(%rdx,%rsi,8)
vmovupd	%ymm3, -960(%rdx,%rsi,8)
vsubpd	-928(%r15,%rsi,8), %ymm4, %ymm2
vsubpd	-896(%r15,%rsi,8), %ymm5, %ymm3
vmovupd	%ymm2, -928(%rdx,%rsi,8)
vmovupd	%ymm3, -896(%rdx,%rsi,8)
vmulpd	-928(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-896(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -928(%rdx,%rsi,8)
vmovupd	%ymm3, -896(%rdx,%rsi,8)
vmovupd	-864(%rdx,%rsi,8), %ymm2
vmovupd	-832(%rdx,%rsi,8), %ymm3
vsubpd	-864(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-832(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -864(%rdx,%rsi,8)
vmovupd	%ymm3, -832(%rdx,%rsi,8)
vmulpd	-864(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-832(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -864(%rdx,%rsi,8)
vmovupd	%ymm3, -832(%rdx,%rsi,8)
vmovupd	-800(%rdx,%rsi,8), %ymm2
vmovupd	-768(%rdx,%rsi,8), %ymm3
vsubpd	-800(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-768(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -800(%rdx,%rsi,8)
vmovupd	%ymm3, -768(%rdx,%rsi,8)
vmulpd	-800(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-768(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -800(%rdx,%rsi,8)
vmovupd	%ymm3, -768(%rdx,%rsi,8)
vmovupd	-736(%rdx,%rsi,8), %ymm2
vmovupd	-704(%rdx,%rsi,8), %ymm3
vsubpd	-736(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-704(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -736(%rdx,%rsi,8)
vmovupd	%ymm3, -704(%rdx,%rsi,8)
vmulpd	-736(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-704(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -736(%rdx,%rsi,8)
vmovupd	%ymm3, -704(%rdx,%rsi,8)
vmovupd	-672(%rdx,%rsi,8), %ymm2
vmovupd	-640(%rdx,%rsi,8), %ymm3
vsubpd	-672(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-640(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -672(%rdx,%rsi,8)
vmovupd	%ymm3, -640(%rdx,%rsi,8)
vmulpd	-672(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-640(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -672(%rdx,%rsi,8)
vmovupd	%ymm3, -640(%rdx,%rsi,8)
cmpq	$1276, %rsi
je	LBB0_22
vmovupd	-608(%rdx,%rsi,8), %ymm2
vmovupd	-576(%rdx,%rsi,8), %ymm3
vmovupd	-544(%rdx,%rsi,8), %ymm4
vmovupd	-512(%rdx,%rsi,8), %ymm5
vsubpd	-608(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-576(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -608(%rdx,%rsi,8)
vmovupd	%ymm3, -576(%rdx,%rsi,8)
vmulpd	-608(%rdi,%rsi,8), %ymm1, %ymm6
vmulpd	-576(%rdi,%rsi,8), %ymm1, %ymm7
vdivpd	%ymm6, %ymm2, %ymm2
vdivpd	%ymm7, %ymm3, %ymm3
vmovupd	%ymm2, -608(%rdx,%rsi,8)
vmovupd	%ymm3, -576(%rdx,%rsi,8)
vsubpd	-544(%r15,%rsi,8), %ymm4, %ymm2
vsubpd	-512(%r15,%rsi,8), %ymm5, %ymm3
vmovupd	%ymm2, -544(%rdx,%rsi,8)
vmovupd	%ymm3, -512(%rdx,%rsi,8)
vmulpd	-544(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-512(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -544(%rdx,%rsi,8)
vmovupd	%ymm3, -512(%rdx,%rsi,8)
vmovupd	-480(%rdx,%rsi,8), %ymm2
vmovupd	-448(%rdx,%rsi,8), %ymm3
vsubpd	-480(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-448(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -480(%rdx,%rsi,8)
vmovupd	%ymm3, -448(%rdx,%rsi,8)
vmulpd	-480(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-448(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -480(%rdx,%rsi,8)
vmovupd	%ymm3, -448(%rdx,%rsi,8)
vmovupd	-416(%rdx,%rsi,8), %ymm2
vmovupd	-384(%rdx,%rsi,8), %ymm3
vsubpd	-416(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-384(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -416(%rdx,%rsi,8)
vmovupd	%ymm3, -384(%rdx,%rsi,8)
vmulpd	-416(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-384(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -416(%rdx,%rsi,8)
vmovupd	%ymm3, -384(%rdx,%rsi,8)
vmovupd	-352(%rdx,%rsi,8), %ymm2
vmovupd	-320(%rdx,%rsi,8), %ymm3
vsubpd	-352(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-320(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -352(%rdx,%rsi,8)
vmovupd	%ymm3, -320(%rdx,%rsi,8)
vmulpd	-352(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-320(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -352(%rdx,%rsi,8)
vmovupd	%ymm3, -320(%rdx,%rsi,8)
vmovupd	-288(%rdx,%rsi,8), %ymm2
vmovupd	-256(%rdx,%rsi,8), %ymm3
vsubpd	-288(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-256(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -288(%rdx,%rsi,8)
vmovupd	%ymm3, -256(%rdx,%rsi,8)
vmulpd	-288(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-256(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -288(%rdx,%rsi,8)
vmovupd	%ymm3, -256(%rdx,%rsi,8)
vmovupd	-224(%rdx,%rsi,8), %ymm2
vmovupd	-192(%rdx,%rsi,8), %ymm3
vsubpd	-224(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-192(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -224(%rdx,%rsi,8)
vmovupd	%ymm3, -192(%rdx,%rsi,8)
vmulpd	-224(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-192(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -224(%rdx,%rsi,8)
vmovupd	%ymm3, -192(%rdx,%rsi,8)
vmovupd	-160(%rdx,%rsi,8), %ymm2
vmovupd	-128(%rdx,%rsi,8), %ymm3
vsubpd	-160(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-128(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -160(%rdx,%rsi,8)
vmovupd	%ymm3, -128(%rdx,%rsi,8)
vmulpd	-160(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-128(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -160(%rdx,%rsi,8)
vmovupd	%ymm3, -128(%rdx,%rsi,8)
vmovupd	-96(%rdx,%rsi,8), %ymm2
vmovupd	-64(%rdx,%rsi,8), %ymm3
vsubpd	-96(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-64(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -96(%rdx,%rsi,8)
vmovupd	%ymm3, -64(%rdx,%rsi,8)
vmulpd	-96(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	-64(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -96(%rdx,%rsi,8)
vmovupd	%ymm3, -64(%rdx,%rsi,8)
vmovupd	-32(%rdx,%rsi,8), %ymm2
vmovupd	(%rdx,%rsi,8), %ymm3
vsubpd	-32(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
vmulpd	-32(%rdi,%rsi,8), %ymm1, %ymm4
vmulpd	(%rdi,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
subq	$-128, %rsi
jmp	LBB0_18
