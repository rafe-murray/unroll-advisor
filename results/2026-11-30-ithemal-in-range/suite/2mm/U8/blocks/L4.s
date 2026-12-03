vmulsd	-56(%rax,%r8,8), %xmm0, %xmm2
vfmadd132sd	(%rdi), %xmm1, %xmm2
vmovsd	%xmm2, (%rcx,%rsi,8)
vmulsd	-48(%rax,%r8,8), %xmm0, %xmm1
vfmadd132sd	7200(%rdi), %xmm2, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmulsd	-40(%rax,%r8,8), %xmm0, %xmm2
vfmadd132sd	14400(%rdi), %xmm1, %xmm2
vmovsd	%xmm2, (%rcx,%rsi,8)
vmulsd	-32(%rax,%r8,8), %xmm0, %xmm1
vfmadd132sd	21600(%rdi), %xmm2, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
cmpq	$1096, %r8
je	LBB0_25
vmulsd	-24(%rax,%r8,8), %xmm0, %xmm2
vfmadd231sd	28800(%rdi), %xmm2, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmulsd	-16(%rax,%r8,8), %xmm0, %xmm2
vfmadd132sd	36000(%rdi), %xmm1, %xmm2
vmovsd	%xmm2, (%rcx,%rsi,8)
vmulsd	-8(%rax,%r8,8), %xmm0, %xmm3
vfmadd132sd	43200(%rdi), %xmm2, %xmm3
vmovsd	%xmm3, (%rcx,%rsi,8)
vmulsd	(%rax,%r8,8), %xmm0, %xmm1
vfmadd132sd	50400(%rdi), %xmm3, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
addq	$8, %r8
addq	$57600, %rdi
jmp	LBB0_23
