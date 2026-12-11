vmovupd	-32(%rdx,%rsi,8), %ymm2
vmovupd	(%rdx,%rsi,8), %ymm3
vsubpd	-32(%r15,%rsi,8), %ymm2, %ymm2
vsubpd	(%r15,%rsi,8), %ymm3, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
vmulpd	-32(%r12,%rsi,8), %ymm1, %ymm4
vmulpd	(%r12,%rsi,8), %ymm1, %ymm5
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm5, %ymm3, %ymm3
vmovupd	%ymm2, -32(%rdx,%rsi,8)
vmovupd	%ymm3, (%rdx,%rsi,8)
addq	$8, %rsi
cmpq	$1204, %rsi
jne	LBB0_21
