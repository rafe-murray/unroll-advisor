vmovsd	-120(%rax,%r9,8), %xmm2
vfmadd132sd	(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-112(%rax,%r9,8), %xmm1
vfmadd132sd	9600(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-104(%rax,%r9,8), %xmm2
vfmadd132sd	19200(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-96(%rax,%r9,8), %xmm1
vfmadd132sd	28800(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
cmpq	$896, %r9
je	LBB0_32
vmovsd	-88(%rax,%r9,8), %xmm2
vfmadd231sd	38400(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-80(%rax,%r9,8), %xmm2
vfmadd132sd	48000(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-72(%rax,%r9,8), %xmm1
vfmadd132sd	57600(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-64(%rax,%r9,8), %xmm2
vfmadd132sd	67200(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-56(%rax,%r9,8), %xmm1
vfmadd132sd	76800(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-48(%rax,%r9,8), %xmm2
vfmadd132sd	86400(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-40(%rax,%r9,8), %xmm1
vfmadd132sd	96000(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-32(%rax,%r9,8), %xmm2
vfmadd132sd	105600(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-24(%rax,%r9,8), %xmm1
vfmadd132sd	115200(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-16(%rax,%r9,8), %xmm2
vfmadd132sd	124800(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	-8(%rax,%r9,8), %xmm3
vfmadd132sd	134400(%r8), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%rdi,8)
vmovsd	(%rax,%r9,8), %xmm1
vfmadd132sd	144000(%r8), %xmm3, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
addq	$16, %r9
addq	$153600, %r8
jmp	LBB0_30
