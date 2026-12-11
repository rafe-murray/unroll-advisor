vmovsd	(%rdi,%r14), %xmm3
vfmadd231sd	(%rdx,%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%r10,%rsi,8)
addq	$9600, %r14
cmpq	$9600000, %r14
jne	LBB0_19
