movl	%r11d, %r14d
imulq	$274877907, %r14, %r14
shrq	$38, %r14
imull	$1000, %r14d, %r14d
movl	%r11d, %r15d
subl	%r14d, %r15d
vcvtsi2sd	%r15d, %xmm31, %xmm16
vdivsd	%xmm9, %xmm16, %xmm16
vmovsd	%xmm16, (%r9,%rbx)
addq	$8, %rbx
incl	%r11d
movq	%rsi, %r14
addq	%rbx, %r14
jne	LBB0_13
