vpbroadcastd	%r11d, %xmm18
vpaddd	%xmm1, %xmm18, %xmm18
vpmuludq	%xmm2, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm3, %xmm19
vpsrld	$10, %xmm19, %xmm19
vpmulld	%xmm4, %xmm19, %xmm19
vpsubd	%xmm19, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %xmm18
leal	(%r8,%r11), %ebx
vpbroadcastd	%ebx, %xmm19
vdivpd	%xmm5, %xmm18, %xmm18
vpaddd	%xmm1, %xmm19, %xmm19
vpmuludq	%xmm2, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm21
vmovlpd	%xmm18, -8(%rsi,%r10,8)
vpermt2d	%xmm21, %xmm3, %xmm20
vpsrld	$10, %xmm20, %xmm20
vpmulld	%xmm4, %xmm20, %xmm20
vmovhpd	%xmm18, -8(%rdi,%r10,8)
vpsubd	%xmm20, %xmm19, %xmm18
vcvtdq2pd	%xmm18, %xmm18
vdivpd	%xmm5, %xmm18, %xmm18
vmovlpd	%xmm18, (%rsi,%r10,8)
vmovhpd	%xmm18, (%rdi,%r10,8)
addq	$2, %r10
addl	%r9d, %r11d
cmpq	$1300, %r10
jne	LBB0_3
