vpmullq	%ymm2, %ymm7, %ymm9
vpmullq	%ymm2, %ymm8, %ymm10
vpaddq	%ymm6, %ymm10, %ymm10
vpaddq	%ymm6, %ymm9, %ymm9
vpmovqd	%ymm9, %xmm9
vpmovqd	%ymm10, %xmm10
vinserti128	$1, %xmm10, %ymm9, %ymm9
vpblendw	$170, %ymm3, %ymm9, %ymm9
vcvtdq2ps	%ymm9, %ymm9
vdivps	%ymm4, %ymm9, %ymm9
vmovups	%ymm9, (%rcx,%rdx,4)
addq	$8, %rdx
vpaddq	%ymm5, %ymm7, %ymm7
vpaddq	%ymm5, %ymm8, %ymm8
cmpq	$2160, %rdx
jne	LBB0_2
