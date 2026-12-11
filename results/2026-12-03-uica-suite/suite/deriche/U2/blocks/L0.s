vpmullq	%ymm3, %ymm9, %ymm11
vpmullq	%ymm3, %ymm10, %ymm12
vpaddq	%ymm7, %ymm12, %ymm13
vpaddq	%ymm7, %ymm11, %ymm14
vpmovqd	%ymm14, %xmm14
vpmovqd	%ymm13, %xmm13
vinserti128	$1, %xmm13, %ymm14, %ymm13
vpblendw	$170, %ymm4, %ymm13, %ymm13
vcvtdq2ps	%ymm13, %ymm13
vpaddq	%ymm8, %ymm12, %ymm12
vpaddq	%ymm8, %ymm11, %ymm11
vpmovqd	%ymm11, %xmm11
vpmovqd	%ymm12, %xmm12
vdivps	%ymm5, %ymm13, %ymm13
vinserti128	$1, %xmm12, %ymm11, %ymm11
vpblendw	$170, %ymm4, %ymm11, %ymm11
vcvtdq2ps	%ymm11, %ymm11
vdivps	%ymm5, %ymm11, %ymm11
vmovups	%ymm13, -32(%rax,%rdx,4)
vmovups	%ymm11, (%rax,%rdx,4)
addq	$16, %rdx
vpaddq	%ymm6, %ymm9, %ymm9
vpaddq	%ymm6, %ymm10, %ymm10
cmpq	$2160, %rdx
jne	LBB0_2
