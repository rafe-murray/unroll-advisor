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
cmpq	$2112, %r15
je	LBB0_40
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
addq	$64, %r15
jmp	LBB0_38
