vmovsd	(%rcx,%r10), %xmm9
vfmadd213sd	(%rsi,%r10), %xmm9, %xmm8
vmovsd	%xmm8, (%rdx,%r10)
vmovsd	-8(%rcx,%r10), %xmm9
vfmadd213sd	-8(%rsi,%r10), %xmm9, %xmm8
vmovsd	%xmm8, -8(%rdx,%r10)
addq	$-16, %r10
cmpq	$-7984, %r10
jne	LBB0_21
