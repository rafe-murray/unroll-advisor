vmovsd	(%rcx,%r10), %xmm10
vfmadd213sd	(%rsi,%r10), %xmm8, %xmm10
vmovsd	%xmm10, (%rdx,%r10)
vmovsd	-8(%rcx,%r10), %xmm9
vfmadd213sd	-8(%rsi,%r10), %xmm10, %xmm9
vmovsd	%xmm9, -8(%rdx,%r10)
cmpq	$-7968, %r10
je	LBB0_29
vmovsd	-16(%rcx,%r10), %xmm8
vfmadd213sd	-16(%rsi,%r10), %xmm8, %xmm9
vmovsd	%xmm9, -16(%rdx,%r10)
vmovsd	-24(%rcx,%r10), %xmm8
vfmadd213sd	-24(%rsi,%r10), %xmm9, %xmm8
vmovsd	%xmm8, -24(%rdx,%r10)
addq	$-32, %r10
jmp	LBB0_27
