vpmullq	%ymm9, %ymm21, %ymm23
vpmullq	%ymm9, %ymm22, %ymm24
vpaddq	%ymm13, %ymm24, %ymm25
vpaddq	%ymm13, %ymm23, %ymm26
vpmovqd	%ymm26, %xmm26
vpmovqd	%ymm25, %xmm25
vinserti32x4	$1, %xmm25, %ymm26, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -224(%rax,%rdx,4)
vpaddq	%ymm14, %ymm24, %ymm0
vpaddq	%ymm14, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -192(%rax,%rdx,4)
vpaddq	%ymm15, %ymm24, %ymm0
vpaddq	%ymm15, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -160(%rax,%rdx,4)
vpaddq	%ymm16, %ymm24, %ymm0
vpaddq	%ymm16, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -128(%rax,%rdx,4)
vpaddq	%ymm17, %ymm24, %ymm0
vpaddq	%ymm17, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -96(%rax,%rdx,4)
vpaddq	%ymm18, %ymm24, %ymm0
vpaddq	%ymm18, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -64(%rax,%rdx,4)
cmpq	$2112, %rdx
je	LBB0_4
vpaddq	%ymm19, %ymm24, %ymm0
vpaddq	%ymm19, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm25, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, -32(%rax,%rdx,4)
vpaddq	%ymm20, %ymm24, %ymm0
vpaddq	%ymm20, %ymm23, %ymm23
vpmovqd	%ymm23, %xmm23
vpmovqd	%ymm0, %xmm0
vinserti32x4	$1, %xmm0, %ymm23, %ymm0
vpblendw	$170, %ymm10, %ymm0, %ymm0
vcvtdq2ps	%ymm0, %ymm0
vdivps	%ymm11, %ymm0, %ymm0
vmovups	%ymm0, (%rax,%rdx,4)
addq	$64, %rdx
vpaddq	%ymm12, %ymm21, %ymm21
vpaddq	%ymm12, %ymm22, %ymm22
jmp	LBB0_2
