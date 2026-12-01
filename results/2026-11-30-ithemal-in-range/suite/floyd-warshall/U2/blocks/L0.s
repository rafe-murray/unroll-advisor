vpmovqd	%ymm18, %xmm20
vpmovqd	%ymm19, %xmm21
vinserti32x4	$1, %xmm21, %ymm20, %ymm20
vpmulld	%ymm17, %ymm20, %ymm21
vpmuludq	%ymm3, %ymm21, %ymm22
vpsrlq	$32, %ymm21, %ymm23
vpmuludq	%ymm3, %ymm23, %ymm23
vpermt2d	%ymm23, %ymm4, %ymm22
vpsubd	%ymm22, %ymm21, %ymm23
vpsrld	$1, %ymm23, %ymm23
vpaddd	%ymm22, %ymm23, %ymm22
vpsrld	$2, %ymm22, %ymm22
vpslld	$3, %ymm22, %ymm23
vpsubd	%ymm23, %ymm22, %ymm22
vpaddd	%ymm22, %ymm21, %ymm21
vpsubd	%ymm5, %ymm21, %ymm21
vpaddq	%ymm15, %ymm19, %ymm22
vpaddq	%ymm15, %ymm18, %ymm23
vpmovqd	%ymm23, %xmm23
vpmovqd	%ymm22, %xmm22
vinserti32x4	$1, %xmm22, %ymm23, %ymm22
vpmulld	%ymm6, %ymm22, %ymm23
vpcmpleud	%ymm7, %ymm23, %k0
vpmulld	%ymm8, %ymm22, %ymm23
vpcmpleud	%ymm9, %ymm23, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm10, %ymm22, %ymm22
vpcmpleud	%ymm11, %ymm22, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm12, %ymm21 {%k1}
vmovdqu64	%ymm21, -32(%rax,%rdx,4)
vpaddd	%ymm13, %ymm20, %ymm20
vpmulld	%ymm17, %ymm20, %ymm20
vpmuludq	%ymm3, %ymm20, %ymm21
vpsrlq	$32, %ymm20, %ymm22
vpmuludq	%ymm3, %ymm22, %ymm22
vpermt2d	%ymm22, %ymm4, %ymm21
vpsubd	%ymm21, %ymm20, %ymm22
vpsrld	$1, %ymm22, %ymm22
vpaddd	%ymm21, %ymm22, %ymm21
vpsrld	$2, %ymm21, %ymm21
vpslld	$3, %ymm21, %ymm22
vpsubd	%ymm22, %ymm21, %ymm21
vpaddd	%ymm21, %ymm20, %ymm20
vpsubd	%ymm5, %ymm20, %ymm20
vpaddq	%ymm16, %ymm19, %ymm21
vpaddq	%ymm16, %ymm18, %ymm22
vpmovqd	%ymm22, %xmm22
vpmovqd	%ymm21, %xmm21
vinserti32x4	$1, %xmm21, %ymm22, %ymm21
vpmulld	%ymm6, %ymm21, %ymm22
vpcmpleud	%ymm7, %ymm22, %k0
vpmulld	%ymm8, %ymm21, %ymm22
vpcmpleud	%ymm9, %ymm22, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm10, %ymm21, %ymm21
vpcmpleud	%ymm11, %ymm21, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm12, %ymm20 {%k1}
vmovdqu64	%ymm20, (%rax,%rdx,4)
addq	$16, %rdx
vpaddq	%ymm14, %ymm18, %ymm18
vpaddq	%ymm14, %ymm19, %ymm19
cmpq	$2800, %rdx
jne	LBB0_2
