vmovsd	(%rdx,%r11,8), %xmm1
vfnmadd231sd	(%r10), %xmm1, %xmm0
incq	%r11
addq	$16000, %r10
cmpq	%r11, %r13
jne	LBB0_41
