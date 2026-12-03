vmulsd	-120(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-120(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-112(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-112(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-104(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-104(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-96(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-96(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-88(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-88(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-80(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-80(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-72(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-72(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-64(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-64(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-56(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-56(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-48(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-48(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-40(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-40(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-32(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-32(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-24(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-24(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	-16(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	-16(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
vmulsd	-8(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd132sd	-8(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rbx,%rax,8)
vmulsd	(%rcx,%rdx,8), %xmm0, %xmm1
vfmadd132sd	(%r14,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rax,8)
addq	$16, %rdx
cmpq	$2015, %rdx
jne	LBB0_25
