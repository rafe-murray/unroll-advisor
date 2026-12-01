vmovsd	(%rcx,%r11,8), %xmm1
vfmadd231sd	(%r10), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%r9,8)
incq	%r11
addq	$7200, %r10
cmpq	$1000, %r11
jne	LBB0_27
