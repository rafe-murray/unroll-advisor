vmovsd	(%r8,%r14), %xmm3
vfmadd231sd	-9600(%rdx,%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
vmovsd	9600(%r8,%r14), %xmm3
vfmadd231sd	(%rdx,%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
addq	$19200, %r14
cmpq	$9600000, %r14
jne	LBB0_19
