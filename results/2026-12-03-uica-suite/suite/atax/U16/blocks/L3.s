vmovsd	-120(%rcx,%rsi,8), %xmm1
vfmadd132sd	-120(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-112(%rcx,%rsi,8), %xmm0
vfmadd132sd	-112(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-104(%rcx,%rsi,8), %xmm1
vfmadd132sd	-104(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-96(%rcx,%rsi,8), %xmm0
vfmadd132sd	-96(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
cmpq	$2111, %rsi
je	LBB0_12
vmovsd	-88(%rcx,%rsi,8), %xmm1
vfmadd231sd	-88(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-80(%rcx,%rsi,8), %xmm1
vfmadd132sd	-80(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-72(%rcx,%rsi,8), %xmm0
vfmadd132sd	-72(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-64(%rcx,%rsi,8), %xmm1
vfmadd132sd	-64(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-56(%rcx,%rsi,8), %xmm0
vfmadd132sd	-56(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-48(%rcx,%rsi,8), %xmm1
vfmadd132sd	-48(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-40(%rcx,%rsi,8), %xmm0
vfmadd132sd	-40(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-32(%rcx,%rsi,8), %xmm1
vfmadd132sd	-32(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-24(%rcx,%rsi,8), %xmm0
vfmadd132sd	-24(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
vmovsd	-16(%rcx,%rsi,8), %xmm1
vfmadd132sd	-16(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%rbx,8)
vmovsd	-8(%rcx,%rsi,8), %xmm2
vfmadd132sd	-8(%r14,%rsi,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r12,%rbx,8)
vmovsd	(%rcx,%rsi,8), %xmm0
vfmadd132sd	(%r14,%rsi,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r12,%rbx,8)
addq	$16, %rsi
jmp	LBB0_10
