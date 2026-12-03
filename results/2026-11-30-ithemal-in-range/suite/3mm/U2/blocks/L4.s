vmovsd	-8(%rax,%r9,8), %xmm1
vfmadd231sd	(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rdi,8)
vmovsd	(%rax,%r9,8), %xmm1
vfmadd231sd	7200(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rdi,8)
addq	$2, %r9
addq	$14400, %r8
cmpq	$1000, %r9
jne	LBB0_21
