movl	%r15d, %ebx
imulq	$1374389535, %rbx, %rbx
shrq	$37, %rbx
imull	$100, %ebx, %r13d
movl	%ecx, %ebx
subl	%r13d, %ebx
movl	%r14d, %r13d
imulq	$1374389535, %r13, %r13
shrq	$37, %r13
imull	$100, %r13d, %eax
movl	%r14d, %r13d
subl	%eax, %r13d
movl	%esi, %eax
imulq	$1374389535, %rax, %rax
shrq	$37, %rax
imull	$100, %eax, %eax
movl	%esi, %r11d
subl	%eax, %r11d
movl	%r10d, %eax
imulq	$1374389535, %rax, %rax
shrq	$37, %rax
imull	$100, %eax, %eax
movl	%edi, %edx
subl	%eax, %edx
addl	%r12d, %edx
vmovd	%edx, %xmm2
vpinsrd	$1, %r11d, %xmm2, %xmm2
addl	%r12d, %ebx
vmovd	%ebx, %xmm3
vpinsrd	$1, %r13d, %xmm3, %xmm3
vcvtdq2pd	%xmm2, %xmm2
vdivpd	%xmm0, %xmm2, %xmm2
vmovlpd	%xmm2, (%r8,%r12,8)
vmovhpd	%xmm2, (%r9,%r12,8)
vcvtdq2pd	%xmm3, %xmm2
vdivpd	%xmm0, %xmm2, %xmm2
vmovlpd	%xmm2, 8(%r8,%r12,8)
vmovhpd	%xmm2, 8(%r9,%r12,8)
addq	$2, %r12
addl	$2, %r15d
addl	$-2, %r14d
addl	$-2, %esi
addl	$2, %r10d
cmpq	$1200, %r12
jne	LBB0_3
