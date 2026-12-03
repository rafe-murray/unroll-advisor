vmovsd	-56(%rbx,%rax,8), %xmm0
vmovsd	-48(%rbx,%rax,8), %xmm1
vaddsd	-56(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -56(%rbx,%rax,8)
vaddsd	-48(%rdx,%rax,8), %xmm1, %xmm0
vmovsd	%xmm0, -48(%rbx,%rax,8)
vmovsd	-40(%rbx,%rax,8), %xmm0
vaddsd	-40(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -40(%rbx,%rax,8)
vmovsd	-32(%rbx,%rax,8), %xmm0
vaddsd	-32(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -32(%rbx,%rax,8)
vmovsd	-24(%rbx,%rax,8), %xmm0
vaddsd	-24(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -24(%rbx,%rax,8)
vmovsd	-16(%rbx,%rax,8), %xmm0
vaddsd	-16(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -16(%rbx,%rax,8)
vmovsd	-8(%rbx,%rax,8), %xmm0
vaddsd	-8(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -8(%rbx,%rax,8)
vmovsd	(%rbx,%rax,8), %xmm0
vaddsd	(%rdx,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, (%rbx,%rax,8)
addq	$8, %rax
cmpq	$2007, %rax
jne	LBB0_21
