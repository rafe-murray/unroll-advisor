vmulsd	-8(%rax,%r9,8), %xmm0, %xmm2
vfmadd231sd	(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rcx,%rdi,8)
vmulsd	(%rax,%r9,8), %xmm0, %xmm2
vfmadd231sd	7200(%r8), %xmm2, %xmm1
vmovsd	%xmm1, (%rcx,%rdi,8)
addq	$2, %r9
addq	$14400, %r8
cmpq	$1100, %r9
jne	LBB0_21
