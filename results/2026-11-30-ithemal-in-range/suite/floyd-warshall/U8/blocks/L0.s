vpmovqd	%ymm8, %xmm6
vpmovqd	%ymm7, %xmm5
vinserti32x4	$1, %xmm5, %ymm6, %ymm24
vpmulld	%ymm4, %ymm24, %ymm25
vpmuludq	%ymm9, %ymm25, %ymm19
vpsrlq	$32, %ymm25, %ymm20
vpmuludq	%ymm9, %ymm20, %ymm20
vpermt2d	%ymm20, %ymm10, %ymm19
vpsubd	%ymm19, %ymm25, %ymm20
vpsrld	$1, %ymm20, %ymm20
vpaddd	%ymm19, %ymm20, %ymm19
vpsrld	$2, %ymm19, %ymm19
vpslld	$3, %ymm19, %ymm20
vpsubd	%ymm20, %ymm19, %ymm19
vpaddd	%ymm19, %ymm25, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm27, %ymm7, %ymm20
vpaddq	%ymm27, %ymm8, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm25, %ymm20
vpmulld	%ymm12, %ymm20, %ymm25
vpcmpleud	%ymm13, %ymm25, %k0
vpmulld	%ymm14, %ymm20, %ymm25
vpcmpleud	%ymm15, %ymm25, %k1
vpmulld	%ymm16, %ymm20, %ymm20
korb	%k1, %k0, %k0
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -224(%rax,%rdx,4)
vpaddd	LCPI0_18(%rip){1to8}, %ymm24, %ymm19
vpmulld	%ymm4, %ymm19, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm20
vpsrlq	$32, %ymm19, %ymm25
vpmuludq	%ymm9, %ymm25, %ymm25
vpermt2d	%ymm25, %ymm10, %ymm20
vpsubd	%ymm20, %ymm19, %ymm25
vpsrld	$1, %ymm25, %ymm25
vpaddd	%ymm20, %ymm25, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm25
vpsubd	%ymm25, %ymm20, %ymm20
vpaddd	%ymm20, %ymm19, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm28, %ymm7, %ymm20
vpaddq	%ymm28, %ymm8, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm25, %ymm20
vpmulld	%ymm12, %ymm20, %ymm25
vpcmpleud	%ymm13, %ymm25, %k0
vpmulld	%ymm14, %ymm20, %ymm25
vpcmpleud	%ymm15, %ymm25, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm20, %ymm20
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -192(%rax,%rdx,4)
vpaddd	LCPI0_19(%rip){1to8}, %ymm24, %ymm19
vpmulld	%ymm4, %ymm19, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm20
vpsrlq	$32, %ymm19, %ymm25
vpmuludq	%ymm9, %ymm25, %ymm25
vpermt2d	%ymm25, %ymm10, %ymm20
vpsubd	%ymm20, %ymm19, %ymm25
vpsrld	$1, %ymm25, %ymm25
vpaddd	%ymm20, %ymm25, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm25
vpsubd	%ymm25, %ymm20, %ymm20
vpaddd	%ymm20, %ymm19, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm29, %ymm7, %ymm20
vpaddq	%ymm29, %ymm8, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm25, %ymm20
vpmulld	%ymm12, %ymm20, %ymm25
vpcmpleud	%ymm13, %ymm25, %k0
vpmulld	%ymm14, %ymm20, %ymm25
vpcmpleud	%ymm15, %ymm25, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm20, %ymm20
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -160(%rax,%rdx,4)
vpaddd	%ymm21, %ymm24, %ymm19
vpmulld	%ymm4, %ymm19, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm20
vpsrlq	$32, %ymm19, %ymm25
vpmuludq	%ymm9, %ymm25, %ymm25
vpermt2d	%ymm25, %ymm10, %ymm20
vpsubd	%ymm20, %ymm19, %ymm25
vpsrld	$1, %ymm25, %ymm25
vpaddd	%ymm20, %ymm25, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm25
vpsubd	%ymm25, %ymm20, %ymm20
vpaddd	%ymm20, %ymm19, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm30, %ymm7, %ymm20
vpaddq	%ymm30, %ymm8, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm25, %ymm20
vpmulld	%ymm12, %ymm20, %ymm25
vpcmpleud	%ymm13, %ymm25, %k0
vpmulld	%ymm14, %ymm20, %ymm25
vpcmpleud	%ymm15, %ymm25, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm20, %ymm20
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -128(%rax,%rdx,4)
vpaddd	%ymm22, %ymm24, %ymm19
vpmulld	%ymm4, %ymm19, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm20
vpsrlq	$32, %ymm19, %ymm25
vpmuludq	%ymm9, %ymm25, %ymm25
vpermt2d	%ymm25, %ymm10, %ymm20
vpsubd	%ymm20, %ymm19, %ymm25
vpsrld	$1, %ymm25, %ymm25
vpaddd	%ymm20, %ymm25, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm25
vpsubd	%ymm25, %ymm20, %ymm20
vpaddd	%ymm20, %ymm19, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm31, %ymm7, %ymm20
vpaddq	%ymm31, %ymm8, %ymm25
vpmovqd	%ymm25, %xmm25
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm25, %ymm20
vpmulld	%ymm12, %ymm20, %ymm25
vpcmpleud	%ymm13, %ymm25, %k0
vpmulld	%ymm14, %ymm20, %ymm25
vpcmpleud	%ymm15, %ymm25, %k1
vpmulld	%ymm16, %ymm20, %ymm20
korb	%k1, %k0, %k0
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -96(%rax,%rdx,4)
vpaddd	%ymm23, %ymm24, %ymm19
vpmulld	%ymm4, %ymm19, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm20
vpsrlq	$32, %ymm19, %ymm24
vpmuludq	%ymm9, %ymm24, %ymm24
vpermt2d	%ymm24, %ymm10, %ymm20
vpsubd	%ymm20, %ymm19, %ymm24
vpsrld	$1, %ymm24, %ymm24
vpaddd	%ymm20, %ymm24, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm24
vpsubd	%ymm24, %ymm20, %ymm20
vpaddd	%ymm20, %ymm19, %ymm19
vpsubd	%ymm11, %ymm19, %ymm19
vpaddq	%ymm0, %ymm7, %ymm20
vpaddq	%ymm0, %ymm8, %ymm24
vpmovqd	%ymm24, %xmm24
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm24, %ymm20
vpmulld	%ymm12, %ymm20, %ymm24
vpcmpleud	%ymm13, %ymm24, %k0
vpmulld	%ymm14, %ymm20, %ymm24
vpcmpleud	%ymm15, %ymm24, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm20, %ymm20
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm19 {%k1}
vmovdqu64	%ymm19, -64(%rax,%rdx,4)
cmpq	$2752, %rdx
je	LBB0_4
vinserti128	$1, %xmm5, %ymm6, %ymm5
vpaddd	LCPI0_23(%rip){1to8}, %ymm5, %ymm6
vinserti32x4	$1, %xmm3, %ymm3, %ymm19
vpmulld	%ymm19, %ymm6, %ymm6
vpmuludq	%ymm9, %ymm6, %ymm20
vpsrlq	$32, %ymm6, %ymm24
vpmuludq	%ymm9, %ymm24, %ymm24
vpermt2d	%ymm24, %ymm10, %ymm20
vpsubd	%ymm20, %ymm6, %ymm24
vpsrld	$1, %ymm24, %ymm24
vpaddd	%ymm20, %ymm24, %ymm20
vpsrld	$2, %ymm20, %ymm20
vpslld	$3, %ymm20, %ymm24
vpsubd	%ymm24, %ymm20, %ymm20
vpaddd	%ymm20, %ymm6, %ymm6
vpsubd	%ymm11, %ymm6, %ymm6
vpaddq	%ymm1, %ymm7, %ymm20
vpaddq	%ymm1, %ymm8, %ymm24
vpmovqd	%ymm24, %xmm24
vpmovqd	%ymm20, %xmm20
vinserti32x4	$1, %xmm20, %ymm24, %ymm20
vpmulld	%ymm12, %ymm20, %ymm24
vpcmpleud	%ymm13, %ymm24, %k0
vpmulld	%ymm14, %ymm20, %ymm24
vpcmpleud	%ymm15, %ymm24, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm20, %ymm20
vpcmpleud	%ymm17, %ymm20, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm6 {%k1}
vmovdqu	%ymm6, -32(%rax,%rdx,4)
vpaddd	LCPI0_24(%rip){1to8}, %ymm5, %ymm5
vpmulld	%ymm19, %ymm5, %ymm5
vpmuludq	%ymm5, %ymm9, %ymm6
vpsrlq	$32, %ymm5, %ymm19
vpmuludq	%ymm9, %ymm19, %ymm19
vpermt2d	%ymm19, %ymm10, %ymm6
vpsubd	%ymm6, %ymm5, %ymm19
vpsrld	$1, %ymm19, %ymm19
vpaddd	%ymm6, %ymm19, %ymm6
vpsrld	$2, %ymm6, %ymm6
vpslld	$3, %ymm6, %ymm19
vpsubd	%ymm19, %ymm6, %ymm6
vpaddd	%ymm6, %ymm5, %ymm5
vpsubd	%ymm11, %ymm5, %ymm5
vpaddq	%ymm2, %ymm7, %ymm6
vpaddq	%ymm2, %ymm8, %ymm19
vpmovqd	%ymm19, %xmm19
vpmovqd	%ymm6, %xmm6
vinserti32x4	$1, %xmm6, %ymm19, %ymm6
vpmulld	%ymm12, %ymm6, %ymm19
vpcmpleud	%ymm13, %ymm19, %k0
vpmulld	%ymm14, %ymm6, %ymm19
vpcmpleud	%ymm15, %ymm19, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm16, %ymm6, %ymm6
vpcmpleud	%ymm17, %ymm6, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm18, %ymm5 {%k1}
vmovdqu	%ymm5, (%rax,%rdx,4)
addq	$64, %rdx
vpaddq	%ymm26, %ymm8, %ymm8
vpaddq	%ymm26, %ymm7, %ymm7
jmp	LBB0_2
