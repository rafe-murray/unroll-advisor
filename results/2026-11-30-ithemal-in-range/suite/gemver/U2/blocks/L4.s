vmulsd	-8(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd231sd	-8(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd231sd	(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
addq	$2, %rdx
cmpq	$2001, %rdx
jne	LBB0_25
