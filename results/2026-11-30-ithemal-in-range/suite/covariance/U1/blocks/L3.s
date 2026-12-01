vmovsd	(%rcx,%r9), %xmm2
vfmadd231sd	(%r8,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
addq	$9600, %r9
cmpq	$13440000, %r9
jne	LBB0_27
