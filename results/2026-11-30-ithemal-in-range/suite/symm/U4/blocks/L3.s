vmulsd	(%r14,%r9,8), %xmm0, %xmm7
vmovsd	-24(%rcx,%rdx,8), %xmm8
vfmadd213sd	(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, (%rax,%r8)
vmovsd	(%r13,%r8), %xmm7
vfmadd231sd	-24(%rcx,%rdx,8), %xmm7, %xmm6
vmulsd	(%r14,%r9,8), %xmm0, %xmm7
vmovsd	-16(%rcx,%rdx,8), %xmm8
vfmadd213sd	9600(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, 9600(%rax,%r8)
vmovsd	9600(%r13,%r8), %xmm7
vfmadd132sd	-16(%rcx,%rdx,8), %xmm6, %xmm7
vmulsd	(%r14,%r9,8), %xmm0, %xmm6
vmovsd	-8(%rcx,%rdx,8), %xmm8
vfmadd213sd	19200(%rax,%r8), %xmm6, %xmm8
vmovsd	%xmm8, 19200(%rax,%r8)
vmovsd	19200(%r13,%r8), %xmm8
vfmadd132sd	-8(%rcx,%rdx,8), %xmm7, %xmm8
vmulsd	(%r14,%r9,8), %xmm0, %xmm6
vmovsd	(%rcx,%rdx,8), %xmm7
vfmadd213sd	28800(%rax,%r8), %xmm6, %xmm7
vmovsd	%xmm7, 28800(%rax,%r8)
vmovsd	28800(%r13,%r8), %xmm6
vfmadd132sd	(%rcx,%rdx,8), %xmm8, %xmm6
addq	$4, %rdx
addq	$38400, %r8
cmpq	%rdx, %rbx
jne	LBB0_34
