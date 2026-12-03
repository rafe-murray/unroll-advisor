vmulsd	-24(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd231sd	-24(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-16(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-16(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-8(%rcx,%rdx,8), %xmm0, %xmm3
vfmadd132sd	-8(%r14,%rdx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%rbx,%rax,8)
vmulsd	(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	(%r14,%rdx,8), %xmm3, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
addq	$4, %rdx
cmpq	$2003, %rdx
jne	LBB0_24
