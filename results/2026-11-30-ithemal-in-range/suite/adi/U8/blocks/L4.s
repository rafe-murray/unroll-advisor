vmovsd	15984(%rdx,%r9), %xmm9
vfmadd213sd	15984(%rdi,%r9), %xmm8, %xmm9
vmovsd	%xmm9, (%rcx,%r9)
vmovsd	15976(%rdx,%r9), %xmm8
vfmadd213sd	15976(%rdi,%r9), %xmm9, %xmm8
vmovsd	%xmm8, -8(%rcx,%r9)
vmovsd	15968(%rdx,%r9), %xmm9
vfmadd213sd	15968(%rdi,%r9), %xmm8, %xmm9
vmovsd	%xmm9, -16(%rcx,%r9)
vmovsd	15960(%rdx,%r9), %xmm8
vfmadd213sd	15960(%rdi,%r9), %xmm9, %xmm8
vmovsd	%xmm8, -24(%rcx,%r9)
vmovsd	15952(%rdx,%r9), %xmm10
vfmadd213sd	15952(%rdi,%r9), %xmm8, %xmm10
vmovsd	%xmm10, -32(%rcx,%r9)
vmovsd	15944(%rdx,%r9), %xmm9
vfmadd213sd	15944(%rdi,%r9), %xmm10, %xmm9
vmovsd	%xmm9, -40(%rcx,%r9)
cmpq	$-7936, %r9
je	LBB0_29
vmovsd	15936(%rdx,%r9), %xmm8
vfmadd213sd	15936(%rdi,%r9), %xmm8, %xmm9
vmovsd	%xmm9, -48(%rcx,%r9)
vmovsd	15928(%rdx,%r9), %xmm8
vfmadd213sd	15928(%rdi,%r9), %xmm9, %xmm8
vmovsd	%xmm8, -56(%rcx,%r9)
addq	$-64, %r9
jmp	LBB0_27
