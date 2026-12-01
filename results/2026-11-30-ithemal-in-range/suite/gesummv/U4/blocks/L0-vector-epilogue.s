vpbroadcastd	%r11d, %xmm14
vpaddd	%xmm1, %xmm14, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm3, %xmm15
vpsrld	$10, %xmm15, %xmm15
vpmulld	%xmm4, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %xmm14
leal	(%r8,%r11), %ebx
vpbroadcastd	%ebx, %xmm15
vdivpd	%xmm5, %xmm14, %xmm14
vpaddd	%xmm1, %xmm15, %xmm15
vpmuludq	%xmm2, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm17
vmovlpd	%xmm14, -8(%rsi,%r10,8)
vpermt2d	%xmm17, %xmm3, %xmm16
vpsrld	$10, %xmm16, %xmm16
vpmulld	%xmm4, %xmm16, %xmm16
vmovhpd	%xmm14, -8(%rdi,%r10,8)
vpsubd	%xmm16, %xmm15, %xmm14
vcvtdq2pd	%xmm14, %xmm14
vdivpd	%xmm5, %xmm14, %xmm14
vmovlpd	%xmm14, (%rsi,%r10,8)
vmovhpd	%xmm14, (%rdi,%r10,8)
addq	$2, %r10
addl	%r9d, %r11d
cmpq	$1300, %r10
jne	LBB0_3
