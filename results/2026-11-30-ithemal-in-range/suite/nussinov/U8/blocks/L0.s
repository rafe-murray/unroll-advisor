vpmovqb	%ymm7, %xmm11
vpmovqb	%ymm6, %xmm12
vpunpckldq	%xmm12, %xmm11, %xmm11
vpmovqb	%ymm3, %xmm12
vpmovqb	%ymm2, %xmm13
vpunpckldq	%xmm13, %xmm12, %xmm12
vinserti128	$1, %xmm12, %ymm11, %ymm15
vpmovqb	%ymm5, %xmm13
vpmovqb	%ymm4, %xmm14
vpunpckldq	%xmm14, %xmm13, %xmm13
vpmovqb	%ymm1, %xmm14
vpmovqb	%ymm0, %xmm16
vpunpckldq	%xmm16, %xmm14, %xmm14
vinserti32x4	$1, %xmm14, %ymm13, %ymm16
vpunpcklqdq	%ymm16, %ymm15, %ymm15
vpsubb	%ymm8, %ymm15, %ymm15
vpand	%ymm9, %ymm15, %ymm15
vmovdqu	%ymm15, -224(%rbx,%rax)
vmovdqu	%ymm15, -192(%rbx,%rax)
vmovdqu	%ymm15, -160(%rbx,%rax)
vmovdqu	%ymm15, -128(%rbx,%rax)
vmovdqu	%ymm15, -96(%rbx,%rax)
vmovdqu	%ymm15, -64(%rbx,%rax)
cmpq	$2528, %rax
je	LBB0_3
vinserti128	$1, %xmm12, %ymm11, %ymm11
vinserti128	$1, %xmm14, %ymm13, %ymm12
vpunpcklqdq	%ymm12, %ymm11, %ymm11
vpsubb	%ymm8, %ymm11, %ymm11
vpand	%ymm9, %ymm11, %ymm11
vmovdqu	%ymm11, -32(%rbx,%rax)
vmovdqu	%ymm11, (%rbx,%rax)
vpaddq	%ymm7, %ymm10, %ymm7
vpaddq	%ymm6, %ymm10, %ymm6
vpaddq	%ymm5, %ymm10, %ymm5
vpaddq	%ymm4, %ymm10, %ymm4
vpaddq	%ymm3, %ymm10, %ymm3
vpaddq	%ymm2, %ymm10, %ymm2
vpaddq	%ymm1, %ymm10, %ymm1
vpaddq	%ymm0, %ymm10, %ymm0
addq	$256, %rax
jmp	LBB0_1
