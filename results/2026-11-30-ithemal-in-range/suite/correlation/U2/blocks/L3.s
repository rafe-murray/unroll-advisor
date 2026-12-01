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
addq	$16, %rsi
cmpq	$1212, %rsi
jne	LBB0_18
