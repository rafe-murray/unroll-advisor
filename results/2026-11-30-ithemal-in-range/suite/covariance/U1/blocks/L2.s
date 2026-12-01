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
addq	$16, %rsi
cmpq	$1212, %rsi
jne	LBB0_15
