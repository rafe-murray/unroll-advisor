vmovupd	-480(%rdx,%rsi,8), %ymm2
vmovupd	-448(%rdx,%rsi,8), %ymm3
vmovupd	-416(%rdx,%rsi,8), %ymm4
vmovupd	-384(%rdx,%rsi,8), %ymm5
vsubpd	-480(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-448(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -480(%rdx,%rsi,8)
vmovupd	%ymm3, -448(%rdx,%rsi,8)
vmulpd	-480(%r12,%rsi,8), %ymm1, %ymm6
vmulpd	-448(%r12,%rsi,8), %ymm1, %ymm7
vdivpd	%ymm6, %ymm2, %ymm2
vdivpd	%ymm7, %ymm3, %ymm3
vmovupd	%ymm2, -480(%rdx,%rsi,8)
vmovupd	%ymm3, -448(%rdx,%rsi,8)
vsubpd	-416(%r15,%rsi,8), %ymm4, %ymm2
vsubpd	-384(%r15,%rsi,8), %ymm5, %ymm3
vmovupd	%ymm2, -416(%rdx,%rsi,8)
vmovupd	%ymm3, -384(%rdx,%rsi,8)
vmulpd	-416(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	-384(%r12,%rsi,8), %ymm1, %ymm5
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
vmulpd	-352(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	-320(%r12,%rsi,8), %ymm1, %ymm5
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
vmulpd	-288(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	-256(%r12,%rsi,8), %ymm1, %ymm5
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
vmulpd	-224(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	-192(%r12,%rsi,8), %ymm1, %ymm5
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
vmulpd	-160(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	-128(%r12,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -160(%rdx,%rsi,8)
vmovupd	%ymm3, -128(%rdx,%rsi,8)
cmpq	$1212, %rsi
je	LBB0_20
vmovupd	-96(%rdx,%rsi,8), %ymm2
vmovupd	-64(%rdx,%rsi,8), %ymm3
vmovupd	-32(%rdx,%rsi,8), %ymm4
vmovupd	(%rdx,%rsi,8), %ymm5
vsubpd	-96(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	-64(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -96(%rdx,%rsi,8)
vmovupd	%ymm3, -64(%rdx,%rsi,8)
vmulpd	-96(%r12,%rsi,8), %ymm1, %ymm6
vmulpd	-64(%r12,%rsi,8), %ymm1, %ymm7
vdivpd	%ymm6, %ymm2, %ymm2
vdivpd	%ymm7, %ymm3, %ymm3
vmovupd	%ymm2, -96(%rdx,%rsi,8)
vmovupd	%ymm3, -64(%rdx,%rsi,8)
vsubpd	-32(%r15,%rsi,8), %ymm4, %ymm2
vsubpd	(%r15,%rsi,8), %ymm5, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
vmulpd	-32(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	(%r12,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
addq	$64, %rsi
jmp	LBB0_16
