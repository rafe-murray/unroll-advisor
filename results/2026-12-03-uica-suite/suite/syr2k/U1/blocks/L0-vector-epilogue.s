movl	%r13d, %esi
imulq	$458129845, %rsi, %rsi
shrq	$39, %rsi
imull	$1200, %esi, %esi
movl	%ecx, %r15d
subl	%esi, %r15d
movl	%r12d, %esi
imulq	$274877907, %rsi, %rsi
shrq	$38, %rsi
imull	$1000, %esi, %edx
movl	%eax, %esi
subl	%edx, %esi
movl	%ebx, %edx
imulq	$458129845, %rdx, %rdx
shrq	$39, %rdx
imull	$1200, %edx, %edx
negl	%edx
addl	%r10d, %edx
incl	%edx
vmovd	%edx, %xmm11
movl	%r14d, %edx
imulq	$274877907, %rdx, %rdx
shrq	$38, %rdx
imull	$1000, %edx, %edx
negl	%edx
addl	%r10d, %edx
addl	$2, %edx
vpinsrd	$1, %edx, %xmm11, %xmm11
addl	%r10d, %r15d
vmovd	%r15d, %xmm12
addl	%r10d, %esi
vpinsrd	$1, %esi, %xmm12, %xmm12
vcvtdq2pd	%xmm11, %xmm11
vdivpd	%xmm4, %xmm11, %xmm11
vmovlpd	%xmm11, -8(%r8,%r11,8)
vmovhpd	%xmm11, -8(%r9,%r11,8)
vcvtdq2pd	%xmm12, %xmm11
vdivpd	%xmm4, %xmm11, %xmm11
vmovlpd	%xmm11, (%r8,%r11,8)
vmovhpd	%xmm11, (%r9,%r11,8)
addl	%edi, %r13d
addl	%edi, %r10d
addl	%edi, %r12d
addq	$2, %r11
addl	%edi, %ebx
addl	%edi, %r14d
cmpq	$1001, %r11
jne	LBB0_3
