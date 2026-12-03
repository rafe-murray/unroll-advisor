vpmullq	%ymm5, %ymm13, %ymm15
vpmullq	%ymm5, %ymm14, %ymm16
vpaddq	%ymm9, %ymm16, %ymm17
vpaddq	%ymm9, %ymm15, %ymm18
vpmovqd	%ymm18, %xmm18
vpmovqd	%ymm17, %xmm17
vinserti32x4	$1, %xmm17, %ymm18, %ymm0
vpblendw	$170, %ymm6, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm7, %ymm0, %ymm0
vmovups	%ymm0, -96(%rax,%rdx,4)
vpaddq	%ymm10, %ymm16, %ymm0
vpaddq	%ymm10, %ymm15, %ymm17
vpmovqd	%ymm17, %xmm17
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm17, %ymm0
vpblendw	$170, %ymm6, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm7, %ymm0, %ymm0
vmovups	%ymm0, -64(%rax,%rdx,4)
cmpq	$2144, %rdx
je	LBB0_4
vpaddq	%ymm11, %ymm16, %ymm0
vpaddq	%ymm11, %ymm15, %ymm17
vpmovqd	%ymm17, %xmm17
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm17, %ymm0
vpblendw	$170, %ymm6, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm7, %ymm0, %ymm0
vmovups	%ymm0, -32(%rax,%rdx,4)
vpaddq	%ymm12, %ymm16, %ymm0
vpaddq	%ymm12, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpmovqd	%ymm0, %xmm0
vinserti128	$1, %xmm0, %ymm15, %ymm0
vpblendw	$170, %ymm6, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm7, %ymm0, %ymm0
vmovups	%ymm0, (%rax,%rdx,4)
addq	$32, %rdx
vpaddq	%ymm8, %ymm13, %ymm13
vpaddq	%ymm8, %ymm14, %ymm14
jmp	LBB0_2
