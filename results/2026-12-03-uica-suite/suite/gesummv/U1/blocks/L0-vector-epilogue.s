vpbroadcastd	%r8d, %xmm11
vpaddd	%xmm1, %xmm11, %xmm11
vpmuludq	%xmm2, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm2, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm3, %xmm12
vpsrld	$10, %xmm12, %xmm12
vpmulld	%xmm4, %xmm12, %xmm12
vpsubd	%xmm12, %xmm11, %xmm11
vcvtdq2pd	%xmm11, %xmm11
leal	(%rcx,%r8), %r10d
vpbroadcastd	%r10d, %xmm12
vdivpd	%xmm5, %xmm11, %xmm11
vpaddd	%xmm1, %xmm12, %xmm12
vpmuludq	%xmm2, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm14
vmovlpd	%xmm11, -8(%rsi,%r9,8)
vpermt2d	%xmm14, %xmm3, %xmm13
vpsrld	$10, %xmm13, %xmm13
vpmulld	%xmm4, %xmm13, %xmm13
vmovhpd	%xmm11, -8(%rbx,%r9,8)
vpsubd	%xmm13, %xmm12, %xmm11
vcvtdq2pd	%xmm11, %xmm11
vdivpd	%xmm5, %xmm11, %xmm11
vmovlpd	%xmm11, (%rsi,%r9,8)
vmovhpd	%xmm11, (%rbx,%r9,8)
addl	%edx, %r8d
addq	$2, %r9
cmpq	$1301, %r9
jne	LBB0_3
