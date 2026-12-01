vpmovqd	%ymm14, %xmm16
vpmovqd	%ymm15, %xmm17
vinserti32x4	$1, %xmm17, %ymm16, %ymm16
vpmulld	%ymm13, %ymm16, %ymm16
vpmuludq	%ymm2, %ymm16, %ymm17
vpsrlq	$32, %ymm16, %ymm18
vpmuludq	%ymm2, %ymm18, %ymm18
vpermt2d	%ymm18, %ymm3, %ymm17
vpsubd	%ymm17, %ymm16, %ymm18
vpsrld	$1, %ymm18, %ymm18
vpaddd	%ymm17, %ymm18, %ymm17
vpsrld	$2, %ymm17, %ymm17
vpslld	$3, %ymm17, %ymm18
vpaddq	%ymm12, %ymm15, %ymm19
vpaddq	%ymm12, %ymm14, %ymm20
vpsubd	%ymm18, %ymm17, %ymm17
vpmovqd	%ymm20, %xmm18
vpmovqd	%ymm19, %xmm19
vinserti32x4	$1, %xmm19, %ymm18, %ymm18
vpmulld	%ymm5, %ymm18, %ymm19
vpaddd	%ymm17, %ymm16, %ymm16
vpcmpleud	%ymm6, %ymm19, %k0
vpmulld	%ymm7, %ymm18, %ymm17
vpcmpleud	%ymm8, %ymm17, %k1
korb	%k1, %k0, %k0
vpsubd	%ymm4, %ymm16, %ymm16
vpmulld	%ymm9, %ymm18, %ymm17
vpcmpleud	%ymm10, %ymm17, %k1
korb	%k0, %k1, %k1
vpbroadcastd	LCPI0_10(%rip), %ymm16 {%k1}
vmovdqu64	%ymm16, (%rcx,%rdx,4)
addq	$8, %rdx
vpaddq	%ymm11, %ymm14, %ymm14
vpaddq	%ymm11, %ymm15, %ymm15
cmpq	$2800, %rdx
jne	LBB0_2
