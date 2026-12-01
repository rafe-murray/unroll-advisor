vpmullq	%ymm17, %ymm16, %ymm7
vpmullq	%ymm17, %ymm15, %ymm8
vpaddq	%ymm21, %ymm8, %ymm9
vpaddq	%ymm21, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -480(%rax,%rdx,4)
vpaddq	%ymm22, %ymm8, %ymm9
vpaddq	%ymm22, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -448(%rax,%rdx,4)
vpaddq	%ymm23, %ymm8, %ymm9
vpaddq	%ymm23, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -416(%rax,%rdx,4)
vpaddq	%ymm24, %ymm8, %ymm9
vpaddq	%ymm24, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -384(%rax,%rdx,4)
vpaddq	%ymm25, %ymm8, %ymm9
vpaddq	%ymm25, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -352(%rax,%rdx,4)
vpaddq	%ymm26, %ymm8, %ymm9
vpaddq	%ymm26, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -320(%rax,%rdx,4)
vpaddq	%ymm27, %ymm8, %ymm9
vpaddq	%ymm27, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -288(%rax,%rdx,4)
vpaddq	%ymm28, %ymm8, %ymm9
vpaddq	%ymm28, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -256(%rax,%rdx,4)
vpaddq	%ymm29, %ymm8, %ymm9
vpaddq	%ymm29, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -224(%rax,%rdx,4)
vpaddq	%ymm30, %ymm8, %ymm9
vpaddq	%ymm30, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -192(%rax,%rdx,4)
vpaddq	%ymm31, %ymm8, %ymm9
vpaddq	%ymm31, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -160(%rax,%rdx,4)
vpaddq	%ymm18, %ymm8, %ymm9
vpaddq	%ymm18, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -128(%rax,%rdx,4)
vpaddq	%ymm1, %ymm8, %ymm9
vpaddq	%ymm1, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -96(%rax,%rdx,4)
vpaddq	%ymm2, %ymm8, %ymm9
vpaddq	%ymm2, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -64(%rax,%rdx,4)
cmpq	$2048, %rdx
je	LBB0_4
vpaddq	%ymm3, %ymm8, %ymm9
vpaddq	%ymm3, %ymm7, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm9, %xmm9
vinserti128	$1, %xmm9, %ymm10, %ymm9
vpblendw	$170, %ymm0, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm19, %ymm9, %ymm9
vmovups	%ymm9, -32(%rax,%rdx,4)
vpaddq	%ymm4, %ymm8, %ymm8
vpaddq	%ymm4, %ymm7, %ymm7
vpmovqd	%ymm7, %xmm7
vpmovqd	%ymm8, %xmm8
vinserti128	$1, %xmm8, %ymm7, %ymm7
vpblendw	$170, %ymm0, %ymm7, %ymm7
vcvtdq2ps	%ymm7, %ymm7
vdivps	%ymm19, %ymm7, %ymm7
vmovups	%ymm7, (%rax,%rdx,4)
subq	$-128, %rdx
vpaddq	%ymm20, %ymm16, %ymm16
vpaddq	%ymm20, %ymm15, %ymm15
jmp	LBB0_2
