vmulsd	-8000(%rcx,%r8), %xmm5, %xmm10
vmulsd	-8000(%r14,%r8), %xmm5, %xmm11
vmulsd	(%r12,%r15,8), %xmm11, %xmm11
vfmadd231sd	(%rbx,%r15,8), %xmm10, %xmm11
vaddsd	(%r9,%rdi,8), %xmm11, %xmm10
vmovsd	%xmm10, (%r9,%rdi,8)
vmulsd	(%rcx,%r8), %xmm5, %xmm10
vmulsd	(%r14,%r8), %xmm5, %xmm11
vmulsd	(%r12,%r15,8), %xmm11, %xmm11
vfmadd231sd	(%rbx,%r15,8), %xmm10, %xmm11
vaddsd	8(%r9,%rdi,8), %xmm11, %xmm10
vmovsd	%xmm10, 8(%r9,%rdi,8)
addq	$2, %rdi
addq	$16000, %r8
cmpq	%rdi, %rsi
jne	LBB0_43
