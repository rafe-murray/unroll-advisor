vpbroadcastd	%r11d, %xmm26
vpaddd	%xmm1, %xmm26, %xmm26
vpmuludq	%xmm2, %xmm26, %xmm27
vpsrlq	$32, %xmm26, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm28
vpermt2d	%xmm28, %xmm3, %xmm27
vpsrld	$10, %xmm27, %xmm27
vpmulld	%xmm4, %xmm27, %xmm27
vpsubd	%xmm27, %xmm26, %xmm26
vcvtdq2pd	%xmm26, %xmm26
leal	(%r8,%r11), %ebx
vpbroadcastd	%ebx, %xmm27
vdivpd	%xmm5, %xmm26, %xmm26
vpaddd	%xmm1, %xmm27, %xmm27
vpmuludq	%xmm2, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm29
vmovlpd	%xmm26, -8(%rsi,%r10,8)
vpermt2d	%xmm29, %xmm3, %xmm28
vpsrld	$10, %xmm28, %xmm28
vpmulld	%xmm4, %xmm28, %xmm28
vmovhpd	%xmm26, -8(%rdi,%r10,8)
vpsubd	%xmm28, %xmm27, %xmm26
vcvtdq2pd	%xmm26, %xmm26
vdivpd	%xmm5, %xmm26, %xmm26
vmovlpd	%xmm26, (%rsi,%r10,8)
vmovhpd	%xmm26, (%rdi,%r10,8)
addq	$2, %r10
addl	%r9d, %r11d
cmpq	$1300, %r10
jne	LBB0_3
