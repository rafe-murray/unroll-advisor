vmulsd	(%rcx,%r11,8), %xmm0, %xmm2
vfmadd231sd	(%r10), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r9,8)
incq	%r11
addq	$7200, %r10
cmpq	$1100, %r11
jne	LBB0_27
