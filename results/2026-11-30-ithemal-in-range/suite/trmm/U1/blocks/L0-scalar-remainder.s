movl	%r9d, %r11d
imulq	$274877907, %r11, %r11
shrq	$38, %r11
imull	$1000, %r11d, %r11d
movl	%r9d, %ebx
subl	%r11d, %ebx
vcvtsi2sd	%ebx, %xmm15, %xmm10
vdivsd	%xmm6, %xmm10, %xmm10
vmovsd	%xmm10, (%rdi,%r10)
addq	$8, %r10
incl	%r9d
movq	%rax, %r11
addq	%r10, %r11
jne	LBB0_8
