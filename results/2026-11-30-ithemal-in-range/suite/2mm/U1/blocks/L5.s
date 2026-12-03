vmovsd	(%rdx,%rbx,8), %xmm2
vfmadd231sd	(%r11), %xmm2, %xmm1
vmovsd	%xmm1, (%rsi,%r10,8)
incq	%rbx
addq	$9600, %r11
cmpq	$900, %rbx
jne	LBB0_37
