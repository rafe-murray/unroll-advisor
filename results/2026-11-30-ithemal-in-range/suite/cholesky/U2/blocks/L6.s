vmovsd	-8(%rcx,%rdi,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdx,%rbx,8)
vmovsd	(%rcx,%rdi,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdx,%rbx,8)
addq	$2, %rdi
cmpq	%rdi, %rsi
jne	LBB0_44
