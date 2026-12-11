vmulsd	(%r15,%r9,8), %xmm0, %xmm7
vmovsd	-56(%rcx,%rdx,8), %xmm8
vfmadd213sd	(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, (%rax,%r8)
vmovsd	(%r13,%r8), %xmm7
vfmadd231sd	-56(%rcx,%rdx,8), %xmm7, %xmm6
vmulsd	(%r15,%r9,8), %xmm0, %xmm7
vmovsd	-48(%rcx,%rdx,8), %xmm8
vfmadd213sd	9600(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, 9600(%rax,%r8)
vmovsd	9600(%r13,%r8), %xmm7
vfmadd132sd	-48(%rcx,%rdx,8), %xmm6, %xmm7
vmulsd	(%r15,%r9,8), %xmm0, %xmm6
vmovsd	-40(%rcx,%rdx,8), %xmm8
vfmadd213sd	19200(%rax,%r8), %xmm6, %xmm8
vmovsd	%xmm8, 19200(%rax,%r8)
vmovsd	19200(%r13,%r8), %xmm6
vfmadd132sd	-40(%rcx,%rdx,8), %xmm7, %xmm6
vmulsd	(%r15,%r9,8), %xmm0, %xmm7
vmovsd	-32(%rcx,%rdx,8), %xmm8
vfmadd213sd	28800(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, 28800(%rax,%r8)
vmovsd	28800(%r13,%r8), %xmm7
vfmadd132sd	-32(%rcx,%rdx,8), %xmm6, %xmm7
vmulsd	(%r15,%r9,8), %xmm0, %xmm6
vmovsd	-24(%rcx,%rdx,8), %xmm8
vfmadd213sd	38400(%rax,%r8), %xmm6, %xmm8
vmovsd	%xmm8, 38400(%rax,%r8)
vmovsd	38400(%r13,%r8), %xmm6
vfmadd132sd	-24(%rcx,%rdx,8), %xmm7, %xmm6
vmulsd	(%r15,%r9,8), %xmm0, %xmm7
vmovsd	-16(%rcx,%rdx,8), %xmm8
vfmadd213sd	48000(%rax,%r8), %xmm7, %xmm8
vmovsd	%xmm8, 48000(%rax,%r8)
vmovsd	48000(%r13,%r8), %xmm7
vfmadd132sd	-16(%rcx,%rdx,8), %xmm6, %xmm7
vmulsd	(%r15,%r9,8), %xmm0, %xmm6
vmovsd	-8(%rcx,%rdx,8), %xmm8
vfmadd213sd	57600(%rax,%r8), %xmm6, %xmm8
vmovsd	%xmm8, 57600(%rax,%r8)
vmovsd	57600(%r13,%r8), %xmm8
vfmadd132sd	-8(%rcx,%rdx,8), %xmm7, %xmm8
vmulsd	(%r15,%r9,8), %xmm0, %xmm6
vmovsd	(%rcx,%rdx,8), %xmm7
vfmadd213sd	67200(%rax,%r8), %xmm6, %xmm7
vmovsd	%xmm7, 67200(%rax,%r8)
vmovsd	67200(%r13,%r8), %xmm6
vfmadd132sd	(%rcx,%rdx,8), %xmm8, %xmm6
addq	$8, %rdx
addq	$76800, %r8
cmpq	%rdx, %r14
jne	LBB0_35
