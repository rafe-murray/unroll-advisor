vmovsd	(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 8(%rdx,%rbx,8)
vmulsd	(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-8000(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8000(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 8(%rdi,%rbx,8)
vmovsd	8(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 16(%rdx,%rbx,8)
vmulsd	8(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7992(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8008(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 16(%rdi,%rbx,8)
vmovsd	16(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 24(%rdx,%rbx,8)
vmulsd	16(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7984(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8016(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	16(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 24(%rdi,%rbx,8)
vmovsd	24(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 32(%rdx,%rbx,8)
vmulsd	24(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7976(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8024(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	24(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 32(%rdi,%rbx,8)
vmovsd	32(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 40(%rdx,%rbx,8)
vmulsd	32(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7968(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8032(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	32(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 40(%rdi,%rbx,8)
vmovsd	40(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 48(%rdx,%rbx,8)
vmulsd	40(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7960(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8040(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	40(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 48(%rdi,%rbx,8)
cmpq	$1992, %rbx
je	LBB0_26
vmovsd	48(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 56(%rdx,%rbx,8)
vmulsd	48(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7952(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8048(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	48(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 56(%rdi,%rbx,8)
vmovsd	56(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 64(%rdx,%rbx,8)
vmulsd	56(%rsi,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-7944(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	8056(%rsi,%rbx,8), %xmm2, %xmm9
vfmadd231sd	56(%rdi,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 64(%rdi,%rbx,8)
addq	$8, %rbx
jmp	LBB0_21
