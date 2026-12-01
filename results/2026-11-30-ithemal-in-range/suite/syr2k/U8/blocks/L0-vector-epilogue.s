movl	%r8d, %eax
imulq	$458129845, %rax, %rax
shrq	$39, %rax
imull	$1200, %eax, %r10d
movl	-56(%rbp), %eax
subl	%r10d, %eax
movl	%r12d, %r10d
imulq	$274877907, %r10, %r10
shrq	$38, %r10
imull	$1000, %r10d, %r9d
movl	-44(%rbp), %r10d
subl	%r9d, %r10d
movl	%r14d, %r9d
imulq	$458129845, %r9, %r9
shrq	$39, %r9
imull	$1200, %r9d, %r9d
negl	%r9d
addl	%r13d, %r9d
incl	%r9d
vmovd	%r9d, %xmm17
movl	%r15d, %r9d
imulq	$274877907, %r9, %r9
shrq	$38, %r9
imull	$1000, %r9d, %r9d
negl	%r9d
addl	%r13d, %r9d
addl	$2, %r9d
vpinsrd	$1, %r9d, %xmm17, %xmm17
addl	%r13d, %eax
vmovd	%eax, %xmm18
addl	%r13d, %r10d
vpinsrd	$1, %r10d, %xmm18, %xmm18
vcvtdq2pd	%xmm17, %xmm17
vdivpd	%xmm10, %xmm17, %xmm17
vmovlpd	%xmm17, -8(%rsi,%rbx,8)
vmovhpd	%xmm17, -8(%rdi,%rbx,8)
vcvtdq2pd	%xmm18, %xmm17
vdivpd	%xmm10, %xmm17, %xmm17
vmovlpd	%xmm17, (%rsi,%rbx,8)
vmovhpd	%xmm17, (%rdi,%rbx,8)
addq	$2, %rbx
addl	%r11d, %r8d
addl	%r11d, %r13d
addl	%r11d, %r12d
addl	%r11d, %r14d
addl	%r11d, %r15d
cmpq	$1000, %rbx
jne	LBB0_3
