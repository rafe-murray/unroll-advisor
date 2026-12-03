vmovsd	-24(%rax,%r9,8), %xmm2
vfmadd231sd	(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-16(%rax,%r9,8), %xmm2
vfmadd132sd	9600(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-8(%rax,%r9,8), %xmm3
vfmadd132sd	19200(%r8), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%rdi,8)
vmovsd	(%rax,%r9,8), %xmm1
vfmadd132sd	28800(%r8), %xmm3, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
addq	$4, %r9
addq	$38400, %r8
cmpq	$900, %r9
jne	LBB0_27
