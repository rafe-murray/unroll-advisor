vmovsd	-56(%rax,%r8,8), %xmm1
vfmadd231sd	(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-48(%rax,%r8,8), %xmm1
vfmadd132sd	7200(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-40(%rax,%r8,8), %xmm0
vfmadd132sd	14400(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-32(%rax,%r8,8), %xmm1
vfmadd132sd	21600(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-24(%rax,%r8,8), %xmm0
vfmadd132sd	28800(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-16(%rax,%r8,8), %xmm1
vfmadd132sd	36000(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-8(%rax,%r8,8), %xmm2
vfmadd132sd	43200(%rdi), %xmm1, %xmm2
vmovsd	%xmm2, (%rcx,%rsi,8)
vmovsd	(%rax,%r8,8), %xmm0
vfmadd132sd	50400(%rdi), %xmm2, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
addq	$8, %r8
addq	$57600, %rdi
cmpq	$1000, %r8
jne	LBB0_23
