vpmovqd	%ymm11, %xmm5
vinserti128	$1, %xmm5, %ymm5, %ymm10
vpmovqd	%ymm3, %xmm6
vpmovqd	%ymm4, %xmm7
vinserti128	$1, %xmm7, %ymm6, %ymm1
vpmulld	%ymm10, %ymm1, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm4, %ymm11, %ymm12
vpaddq	%ymm3, %ymm11, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
vpmulld	%ymm24, %ymm12, %ymm12
korb	%k1, %k0, %k0
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -480(%rax,%rdx,4)
vpaddd	LCPI0_26(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vmovdqa	32(%rsp), %ymm13
vpaddq	%ymm4, %ymm13, %ymm12
vpaddq	%ymm3, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -448(%rax,%rdx,4)
vpaddd	LCPI0_27(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vmovdqa	128(%rsp), %ymm13
vpaddq	%ymm4, %ymm13, %ymm12
vpaddq	%ymm3, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -416(%rax,%rdx,4)
vpaddd	LCPI0_28(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm4, %ymm14, %ymm12
vpaddq	%ymm3, %ymm14, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -384(%rax,%rdx,4)
vpaddd	LCPI0_29(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm4, %ymm15, %ymm12
vpaddq	%ymm3, %ymm15, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
vpmulld	%ymm24, %ymm12, %ymm12
korb	%k1, %k0, %k0
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -352(%rax,%rdx,4)
vpaddd	LCPI0_30(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm16, %ymm4, %ymm12
vpaddq	%ymm16, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -320(%rax,%rdx,4)
vpaddd	LCPI0_31(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm4, %ymm8, %ymm12
vpaddq	%ymm3, %ymm8, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -288(%rax,%rdx,4)
vpaddd	LCPI0_32(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm4, %ymm9, %ymm12
vpaddq	%ymm3, %ymm9, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -256(%rax,%rdx,4)
vpaddd	LCPI0_33(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm27, %ymm4, %ymm12
vpaddq	%ymm27, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
vpmulld	%ymm24, %ymm12, %ymm12
korb	%k1, %k0, %k0
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -224(%rax,%rdx,4)
vpaddd	LCPI0_34(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm28, %ymm4, %ymm12
vpaddq	%ymm28, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -192(%rax,%rdx,4)
vpaddd	LCPI0_35(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm29, %ymm4, %ymm12
vpaddq	%ymm29, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -160(%rax,%rdx,4)
vpaddd	LCPI0_36(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vpaddq	%ymm30, %ymm4, %ymm12
vpaddq	%ymm30, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm12, %ymm12
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -128(%rax,%rdx,4)
vpaddd	LCPI0_37(%rip){1to8}, %ymm1, %ymm2
vpmulld	%ymm10, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm12
vpsrlq	$32, %ymm2, %ymm13
vpmuludq	%ymm17, %ymm13, %ymm13
vpermt2d	%ymm13, %ymm18, %ymm12
vpsubd	%ymm12, %ymm2, %ymm13
vpsrld	$1, %ymm13, %ymm13
vpaddd	%ymm12, %ymm13, %ymm12
vpsrld	$2, %ymm12, %ymm12
vpslld	$3, %ymm12, %ymm13
vpsubd	%ymm13, %ymm12, %ymm12
vpaddd	%ymm2, %ymm12, %ymm2
vpaddq	%ymm31, %ymm4, %ymm12
vpaddq	%ymm31, %ymm3, %ymm13
vpmovqd	%ymm13, %xmm13
vpmovqd	%ymm12, %xmm12
vinserti128	$1, %xmm12, %ymm13, %ymm12
vpmulld	%ymm20, %ymm12, %ymm13
vpcmpleud	%ymm21, %ymm13, %k0
vpmulld	%ymm22, %ymm12, %ymm13
vpcmpleud	%ymm23, %ymm13, %k1
vpsubd	%ymm19, %ymm2, %ymm2
vpmulld	%ymm24, %ymm12, %ymm12
korb	%k1, %k0, %k0
vpcmpleud	%ymm25, %ymm12, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -96(%rax,%rdx,4)
vpaddd	LCPI0_38(%rip){1to8}, %ymm1, %ymm1
vpmulld	%ymm10, %ymm1, %ymm1
vpmuludq	%ymm17, %ymm1, %ymm2
vpsrlq	$32, %ymm1, %ymm10
vpmuludq	%ymm17, %ymm10, %ymm10
vpermt2d	%ymm10, %ymm18, %ymm2
vpsubd	%ymm2, %ymm1, %ymm10
vpsrld	$1, %ymm10, %ymm10
vpaddd	%ymm2, %ymm10, %ymm2
vpsrld	$2, %ymm2, %ymm2
vpslld	$3, %ymm2, %ymm10
vpsubd	%ymm10, %ymm2, %ymm2
vpaddd	%ymm2, %ymm1, %ymm1
vpaddq	%ymm0, %ymm4, %ymm2
vpaddq	%ymm0, %ymm3, %ymm10
vpmovqd	%ymm10, %xmm10
vpmovqd	%ymm2, %xmm2
vinserti128	$1, %xmm2, %ymm10, %ymm2
vpmulld	%ymm20, %ymm2, %ymm10
vpmulld	%ymm22, %ymm2, %ymm12
vpcmpleud	%ymm21, %ymm10, %k0
vpcmpleud	%ymm23, %ymm12, %k1
vpmulld	%ymm24, %ymm2, %ymm2
vpcmpleud	%ymm25, %ymm2, %k2
korb	%k1, %k0, %k0
vpsubd	%ymm19, %ymm1, %ymm1
korb	%k0, %k2, %k1
vmovdqa32	%ymm26, %ymm1 {%k1}
vmovdqu	%ymm1, -64(%rax,%rdx,4)
cmpq	$2688, %rdx
je	LBB0_4
vinserti128	$1, %xmm7, %ymm6, %ymm1
vpaddd	LCPI0_39(%rip){1to8}, %ymm1, %ymm2
vinserti128	$1, %xmm5, %ymm5, %ymm5
vpmulld	%ymm5, %ymm2, %ymm2
vpmuludq	%ymm17, %ymm2, %ymm6
vpsrlq	$32, %ymm2, %ymm7
vpmuludq	%ymm17, %ymm7, %ymm7
vpermt2d	%ymm7, %ymm18, %ymm6
vpsubd	%ymm6, %ymm2, %ymm7
vpsrld	$1, %ymm7, %ymm7
vpaddd	%ymm6, %ymm7, %ymm6
vpsrld	$2, %ymm6, %ymm6
vpslld	$3, %ymm6, %ymm7
vpsubd	%ymm7, %ymm6, %ymm6
vpaddd	%ymm6, %ymm2, %ymm2
vpsubd	%ymm19, %ymm2, %ymm2
vmovdqa	192(%rsp), %ymm7
vpaddq	%ymm7, %ymm4, %ymm6
vpaddq	%ymm7, %ymm3, %ymm7
vpmovqd	%ymm7, %xmm7
vpmovqd	%ymm6, %xmm6
vinserti128	$1, %xmm6, %ymm7, %ymm6
vpmulld	%ymm20, %ymm6, %ymm7
vpcmpleud	%ymm21, %ymm7, %k0
vpmulld	%ymm22, %ymm6, %ymm7
vpcmpleud	%ymm23, %ymm7, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm6, %ymm6
vpcmpleud	%ymm25, %ymm6, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm2 {%k1}
vmovdqu	%ymm2, -32(%rax,%rdx,4)
vpaddd	LCPI0_40(%rip){1to8}, %ymm1, %ymm1
vpmulld	%ymm5, %ymm1, %ymm1
vpmuludq	%ymm17, %ymm1, %ymm2
vpsrlq	$32, %ymm1, %ymm5
vpmuludq	%ymm17, %ymm5, %ymm5
vpermt2d	%ymm5, %ymm18, %ymm2
vpsubd	%ymm2, %ymm1, %ymm5
vpsrld	$1, %ymm5, %ymm5
vpaddd	%ymm2, %ymm5, %ymm2
vpsrld	$2, %ymm2, %ymm2
vpslld	$3, %ymm2, %ymm5
vpsubd	%ymm5, %ymm2, %ymm2
vpaddd	%ymm2, %ymm1, %ymm1
vpsubd	%ymm19, %ymm1, %ymm1
vmovdqa	160(%rsp), %ymm5
vpaddq	%ymm5, %ymm4, %ymm2
vpaddq	%ymm5, %ymm3, %ymm5
vpmovqd	%ymm5, %xmm5
vpmovqd	%ymm2, %xmm2
vinserti128	$1, %xmm2, %ymm5, %ymm2
vpmulld	%ymm20, %ymm2, %ymm5
vpcmpleud	%ymm21, %ymm5, %k0
vpmulld	%ymm22, %ymm2, %ymm5
vpcmpleud	%ymm23, %ymm5, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm24, %ymm2, %ymm2
vpcmpleud	%ymm25, %ymm2, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm26, %ymm1 {%k1}
vmovdqu	%ymm1, (%rax,%rdx,4)
subq	$-128, %rdx
vpbroadcastq	LCPI0_41(%rip), %ymm1
vpaddq	%ymm1, %ymm3, %ymm3
vpaddq	%ymm1, %ymm4, %ymm4
jmp	LBB0_2
