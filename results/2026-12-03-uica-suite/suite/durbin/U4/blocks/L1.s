vmovsd	(%rdi), %xmm1
vfmadd231sd	(%r14,%rsi,8), %xmm1, %xmm0
movq	%rsi, %r8
xorq	%rax, %r8
vmovsd	(%rdx,%r8,8), %xmm1
vfmadd132sd	8(%r14,%rsi,8), %xmm0, %xmm1
movq	%rsi, %r8
xorq	%r9, %r8
vmovsd	(%rdx,%r8,8), %xmm2
vfmadd132sd	16(%r14,%rsi,8), %xmm1, %xmm2
movq	%rsi, %r8
xorq	%r15, %r8
vmovsd	(%rdx,%r8,8), %xmm0
vfmadd132sd	24(%r14,%rsi,8), %xmm2, %xmm0
addq	$4, %rsi
addq	$-32, %rdi
cmpq	%rsi, %rcx
jne	LBB0_7
