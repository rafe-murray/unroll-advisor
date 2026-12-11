movl	%r8d, %eax
imulq	$458129845, %rax, %rax
shrq	$39, %rax
imull	$1200, %eax, %r10d
movl	-48(%rbp), %eax
subl	%r10d, %eax
movl	%r12d, %r10d
imulq	$274877907, %r10, %r10
shrq	$38, %r10
imull	$1000, %r10d, %r9d
movl	-56(%rbp), %r10d
subl	%r9d, %r10d
movl	%r14d, %r9d
imulq	$458129845, %r9, %r9
shrq	$39, %r9
imull	$1200, %r9d, %r9d
negl	%r9d
addl	%r13d, %r9d
incl	%r9d
vmovd	%r9d, %xmm12
movl	%r15d, %r9d
imulq	$274877907, %r9, %r9
shrq	$38, %r9
imull	$1000, %r9d, %r9d
negl	%r9d
addl	%r13d, %r9d
addl	$2, %r9d
vpinsrd	$1, %r9d, %xmm12, %xmm12
addl	%r13d, %eax
vmovd	%eax, %xmm13
addl	%r13d, %r10d
vpinsrd	$1, %r10d, %xmm13, %xmm13
vcvtdq2pd	%xmm12, %xmm12
vdivpd	%xmm5, %xmm12, %xmm12
vmovlpd	%xmm12, -8(%rsi,%rbx,8)
vmovhpd	%xmm12, -8(%rdi,%rbx,8)
vcvtdq2pd	%xmm13, %xmm12
vdivpd	%xmm5, %xmm12, %xmm12
vmovlpd	%xmm12, (%rsi,%rbx,8)
vmovhpd	%xmm12, (%rdi,%rbx,8)
addq	$2, %rbx
addl	%r11d, %r8d
addl	%r11d, %r13d
addl	%r11d, %r12d
addl	%r11d, %r14d
addl	%r11d, %r15d
cmpq	$1000, %rbx
jne	LBB0_3
