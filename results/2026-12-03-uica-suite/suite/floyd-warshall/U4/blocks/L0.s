vpmovqd	%ymm25, %xmm27
vpmovqd	%ymm26, %xmm28
vinserti32x4	$1, %xmm28, %ymm27, %ymm29
vpmulld	%ymm24, %ymm29, %ymm30
vpmuludq	%ymm5, %ymm30, %ymm31
vpsrlq	$32, %ymm30, %ymm0
vpmuludq	%ymm5, %ymm0, %ymm0
vpermt2d	%ymm0, %ymm6, %ymm31
vpsubd	%ymm31, %ymm30, %ymm0
vpsrld	$1, %ymm0, %ymm0
vpaddd	%ymm31, %ymm0, %ymm0
vpsrld	$2, %ymm0, %ymm0
vpslld	$3, %ymm0, %ymm31
vpsubd	%ymm31, %ymm0, %ymm0
vpaddd	%ymm0, %ymm30, %ymm0
vpsubd	%ymm7, %ymm0, %ymm0
vpaddq	%ymm19, %ymm26, %ymm30
vpaddq	%ymm19, %ymm25, %ymm31
vpmovqd	%ymm31, %xmm31
vpmovqd	%ymm30, %xmm30
vinserti32x4	$1, %xmm30, %ymm31, %ymm30
vpmulld	%ymm8, %ymm30, %ymm31
vpcmpleud	%ymm9, %ymm31, %k0
vpmulld	%ymm10, %ymm30, %ymm31
vpcmpleud	%ymm11, %ymm31, %k1
vpmulld	%ymm12, %ymm30, %ymm30
korb	%k1, %k0, %k0
vpcmpleud	%ymm13, %ymm30, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm14, %ymm0 {%k1}
vmovdqu	%ymm0, -96(%rax,%rdx,4)
vpaddd	%ymm15, %ymm29, %ymm0
vpmulld	%ymm24, %ymm0, %ymm0
vpmuludq	%ymm5, %ymm0, %ymm29
vpsrlq	$32, %ymm0, %ymm30
vpmuludq	%ymm5, %ymm30, %ymm30
vpermt2d	%ymm30, %ymm6, %ymm29
vpsubd	%ymm29, %ymm0, %ymm30
vpsrld	$1, %ymm30, %ymm30
vpaddd	%ymm29, %ymm30, %ymm29
vpsrld	$2, %ymm29, %ymm29
vpslld	$3, %ymm29, %ymm30
vpsubd	%ymm30, %ymm29, %ymm29
vpaddd	%ymm29, %ymm0, %ymm0
vpsubd	%ymm7, %ymm0, %ymm0
vpaddq	%ymm20, %ymm26, %ymm29
vpaddq	%ymm20, %ymm25, %ymm30
vpmovqd	%ymm30, %xmm30
vpmovqd	%ymm29, %xmm29
vinserti32x4	$1, %xmm29, %ymm30, %ymm29
vpmulld	%ymm8, %ymm29, %ymm30
vpcmpleud	%ymm9, %ymm30, %k0
vpmulld	%ymm10, %ymm29, %ymm30
vpcmpleud	%ymm11, %ymm30, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm12, %ymm29, %ymm29
vpcmpleud	%ymm13, %ymm29, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm14, %ymm0 {%k1}
vmovdqu	%ymm0, -64(%rax,%rdx,4)
cmpq	$2784, %rdx
je	LBB0_4
vinserti32x4	$1, %xmm28, %ymm27, %ymm0
vpaddd	%ymm16, %ymm0, %ymm27
vinserti32x4	$1, %xmm23, %ymm23, %ymm28
vpmulld	%ymm28, %ymm27, %ymm27
vpmuludq	%ymm5, %ymm27, %ymm29
vpsrlq	$32, %ymm27, %ymm30
vpmuludq	%ymm5, %ymm30, %ymm30
vpermt2d	%ymm30, %ymm6, %ymm29
vpsubd	%ymm29, %ymm27, %ymm30
vpsrld	$1, %ymm30, %ymm30
vpaddd	%ymm29, %ymm30, %ymm29
vpsrld	$2, %ymm29, %ymm29
vpslld	$3, %ymm29, %ymm30
vpsubd	%ymm30, %ymm29, %ymm29
vpaddd	%ymm29, %ymm27, %ymm27
vpsubd	%ymm7, %ymm27, %ymm27
vpaddq	%ymm21, %ymm26, %ymm29
vpaddq	%ymm21, %ymm25, %ymm30
vpmovqd	%ymm30, %xmm30
vpmovqd	%ymm29, %xmm29
vinserti32x4	$1, %xmm29, %ymm30, %ymm29
vpmulld	%ymm8, %ymm29, %ymm30
vpcmpleud	%ymm9, %ymm30, %k0
vpmulld	%ymm10, %ymm29, %ymm30
vpcmpleud	%ymm11, %ymm30, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm12, %ymm29, %ymm29
vpcmpleud	%ymm13, %ymm29, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm14, %ymm27 {%k1}
vmovdqu64	%ymm27, -32(%rax,%rdx,4)
vpaddd	%ymm17, %ymm0, %ymm0
vpmulld	%ymm28, %ymm0, %ymm0
vpmuludq	%ymm5, %ymm0, %ymm27
vpsrlq	$32, %ymm0, %ymm28
vpmuludq	%ymm5, %ymm28, %ymm28
vpermt2d	%ymm28, %ymm6, %ymm27
vpsubd	%ymm27, %ymm0, %ymm28
vpsrld	$1, %ymm28, %ymm28
vpaddd	%ymm27, %ymm28, %ymm27
vpsrld	$2, %ymm27, %ymm27
vpslld	$3, %ymm27, %ymm28
vpsubd	%ymm28, %ymm27, %ymm27
vpaddd	%ymm27, %ymm0, %ymm0
vpsubd	%ymm7, %ymm0, %ymm0
vpaddq	%ymm22, %ymm26, %ymm27
vpaddq	%ymm22, %ymm25, %ymm28
vpmovqd	%ymm28, %xmm28
vpmovqd	%ymm27, %xmm27
vinserti32x4	$1, %xmm27, %ymm28, %ymm27
vpmulld	%ymm8, %ymm27, %ymm28
vpcmpleud	%ymm9, %ymm28, %k0
vpmulld	%ymm10, %ymm27, %ymm28
vpcmpleud	%ymm11, %ymm28, %k1
korb	%k1, %k0, %k0
vpmulld	%ymm12, %ymm27, %ymm27
vpcmpleud	%ymm13, %ymm27, %k1
korb	%k0, %k1, %k1
vmovdqa32	%ymm14, %ymm0 {%k1}
vmovdqu	%ymm0, (%rax,%rdx,4)
addq	$32, %rdx
vpaddq	%ymm18, %ymm25, %ymm25
vpaddq	%ymm18, %ymm26, %ymm26
jmp	LBB0_2
