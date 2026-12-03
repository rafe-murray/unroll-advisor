vmovsd	-120(%rax,%r8,8), %xmm1
vfmadd132sd	(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-112(%rax,%r8,8), %xmm0
vfmadd132sd	7200(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-104(%rax,%r8,8), %xmm1
vfmadd132sd	14400(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-96(%rax,%r8,8), %xmm0
vfmadd132sd	21600(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-88(%rax,%r8,8), %xmm1
vfmadd132sd	28800(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-80(%rax,%r8,8), %xmm0
vfmadd132sd	36000(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-72(%rax,%r8,8), %xmm1
vfmadd132sd	43200(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-64(%rax,%r8,8), %xmm0
vfmadd132sd	50400(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
cmpq	$992, %r8
je	LBB0_25
vmovsd	-56(%rax,%r8,8), %xmm1
vfmadd231sd	57600(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-48(%rax,%r8,8), %xmm1
vfmadd132sd	64800(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-40(%rax,%r8,8), %xmm0
vfmadd132sd	72000(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-32(%rax,%r8,8), %xmm1
vfmadd132sd	79200(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-24(%rax,%r8,8), %xmm0
vfmadd132sd	86400(%rdi), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
vmovsd	-16(%rax,%r8,8), %xmm1
vfmadd132sd	93600(%rdi), %xmm0, %xmm1
vmovsd	%xmm1, (%rcx,%rsi,8)
vmovsd	-8(%rax,%r8,8), %xmm2
vfmadd132sd	100800(%rdi), %xmm1, %xmm2
vmovsd	%xmm2, (%rcx,%rsi,8)
vmovsd	(%rax,%r8,8), %xmm0
vfmadd132sd	108000(%rdi), %xmm2, %xmm0
vmovsd	%xmm0, (%rcx,%rsi,8)
addq	$16, %r8
addq	$115200, %rdi
jmp	LBB0_23
