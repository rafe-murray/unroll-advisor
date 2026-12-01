vmovsd	15984(%rsi,%rbx), %xmm9
vfmadd213sd	15984(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, (%rdx,%rbx)
vmovsd	15976(%rsi,%rbx), %xmm8
vfmadd213sd	15976(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -8(%rdx,%rbx)
vmovsd	15968(%rsi,%rbx), %xmm9
vfmadd213sd	15968(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -16(%rdx,%rbx)
vmovsd	15960(%rsi,%rbx), %xmm8
vfmadd213sd	15960(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -24(%rdx,%rbx)
vmovsd	15952(%rsi,%rbx), %xmm9
vfmadd213sd	15952(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -32(%rdx,%rbx)
vmovsd	15944(%rsi,%rbx), %xmm8
vfmadd213sd	15944(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -40(%rdx,%rbx)
cmpq	$-7936, %rbx
je	LBB0_29
vmovsd	15936(%rsi,%rbx), %xmm9
vfmadd213sd	15936(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -48(%rdx,%rbx)
vmovsd	15928(%rsi,%rbx), %xmm9
vfmadd213sd	15928(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -56(%rdx,%rbx)
vmovsd	15920(%rsi,%rbx), %xmm8
vfmadd213sd	15920(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -64(%rdx,%rbx)
vmovsd	15912(%rsi,%rbx), %xmm9
vfmadd213sd	15912(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -72(%rdx,%rbx)
vmovsd	15904(%rsi,%rbx), %xmm8
vfmadd213sd	15904(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -80(%rdx,%rbx)
vmovsd	15896(%rsi,%rbx), %xmm9
vfmadd213sd	15896(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -88(%rdx,%rbx)
vmovsd	15888(%rsi,%rbx), %xmm8
vfmadd213sd	15888(%r8,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, -96(%rdx,%rbx)
vmovsd	15880(%rsi,%rbx), %xmm9
vfmadd213sd	15880(%r8,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, -104(%rdx,%rbx)
vmovsd	15872(%rsi,%rbx), %xmm10
vfmadd213sd	15872(%r8,%rbx), %xmm9, %xmm10
vmovsd	%xmm10, -112(%rdx,%rbx)
vmovsd	15864(%rsi,%rbx), %xmm8
vfmadd213sd	15864(%r8,%rbx), %xmm10, %xmm8
vmovsd	%xmm8, -120(%rdx,%rbx)
addq	$-128, %rbx
jmp	LBB0_27
