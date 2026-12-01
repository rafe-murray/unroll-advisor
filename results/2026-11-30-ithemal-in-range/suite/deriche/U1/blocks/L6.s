vmovups	-96(%rsi,%r15,4), %ymm0
vmovups	-64(%rsi,%r15,4), %ymm1
vmovups	-32(%rsi,%r15,4), %ymm2
vmovups	(%rsi,%r15,4), %ymm3
vaddps	-96(%rdx,%r15,4), %ymm0, %ymm0
vaddps	-64(%rdx,%r15,4), %ymm1, %ymm1
vaddps	-32(%rdx,%r15,4), %ymm2, %ymm2
vaddps	(%rdx,%r15,4), %ymm3, %ymm3
vmovups	%ymm0, -96(%rcx,%r15,4)
vmovups	%ymm1, -64(%rcx,%r15,4)
vmovups	%ymm2, -32(%rcx,%r15,4)
vmovups	%ymm3, (%rcx,%r15,4)
addq	$32, %r15
cmpq	$2144, %r15
jne	LBB0_45
