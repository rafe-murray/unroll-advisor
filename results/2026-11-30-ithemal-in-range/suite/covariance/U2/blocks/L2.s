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
cmpq	$1212, %rsi
je	LBB0_18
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
addq	$32, %rsi
jmp	LBB0_14
