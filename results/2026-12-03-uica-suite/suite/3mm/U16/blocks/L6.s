vmovsd	-120(%rax,%r9,8), %xmm1
vfmadd132sd	(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-112(%rax,%r9,8), %xmm0
vfmadd132sd	8800(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-104(%rax,%r9,8), %xmm1
vfmadd132sd	17600(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-96(%rax,%r9,8), %xmm0
vfmadd132sd	26400(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
cmpq	$896, %r9
je	LBB0_38
vmovsd	-88(%rax,%r9,8), %xmm1
vfmadd231sd	35200(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-80(%rax,%r9,8), %xmm1
vfmadd132sd	44000(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-72(%rax,%r9,8), %xmm0
vfmadd132sd	52800(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-64(%rax,%r9,8), %xmm1
vfmadd132sd	61600(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-56(%rax,%r9,8), %xmm0
vfmadd132sd	70400(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-48(%rax,%r9,8), %xmm1
vfmadd132sd	79200(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-40(%rax,%r9,8), %xmm0
vfmadd132sd	88000(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-32(%rax,%r9,8), %xmm1
vfmadd132sd	96800(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-24(%rax,%r9,8), %xmm0
vfmadd132sd	105600(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
vmovsd	-16(%rax,%r9,8), %xmm1
vfmadd132sd	114400(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdx,%rdi,8)
vmovsd	-8(%rax,%r9,8), %xmm2
vfmadd132sd	123200(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%rdi,8)
vmovsd	(%rax,%r9,8), %xmm0
vfmadd132sd	132000(%r8), %xmm2, %xmm0
vmovsd	%xmm0, (%rdx,%rdi,8)
addq	$16, %r9
addq	$140800, %r8
jmp	LBB0_36
