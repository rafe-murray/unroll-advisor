vpbroadcastd	%r11d, %xmm12
vpaddd	%xmm1, %xmm12, %xmm12
vpmuludq	%xmm2, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm3, %xmm13
vpsrld	$10, %xmm13, %xmm13
vpmulld	%xmm4, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %xmm12
leal	(%r8,%r11), %ebx
vpbroadcastd	%ebx, %xmm13
vdivpd	%xmm5, %xmm12, %xmm12
vpaddd	%xmm1, %xmm13, %xmm13
vpmuludq	%xmm2, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm2, %xmm15, %xmm15
vmovlpd	%xmm12, -8(%rsi,%r10,8)
vpermt2d	%xmm15, %xmm3, %xmm14
vpsrld	$10, %xmm14, %xmm14
vpmulld	%xmm4, %xmm14, %xmm14
vmovhpd	%xmm12, -8(%rdi,%r10,8)
vpsubd	%xmm14, %xmm13, %xmm12
vcvtdq2pd	%xmm12, %xmm12
vdivpd	%xmm5, %xmm12, %xmm12
vmovlpd	%xmm12, (%rsi,%r10,8)
vmovhpd	%xmm12, (%rdi,%r10,8)
addq	$2, %r10
addl	%r9d, %r11d
cmpq	$1300, %r10
jne	LBB0_3
