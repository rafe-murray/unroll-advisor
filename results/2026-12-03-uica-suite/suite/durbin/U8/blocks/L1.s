vmovsd	(%rdi), %xmm1
vfmadd231sd	(%r14,%rdx,8), %xmm1, %xmm0
movq	%rdx, %r8
xorq	%r13, %r8
vmovsd	(%rcx,%r8,8), %xmm1
vfmadd132sd	8(%r14,%rdx,8), %xmm0, %xmm1
movq	%rdx, %r8
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm0
vfmadd132sd	16(%r14,%rdx,8), %xmm1, %xmm0
movq	%rdx, %r8
xorq	%rax, %r8
vmovsd	(%rcx,%r8,8), %xmm1
vfmadd132sd	24(%r14,%rdx,8), %xmm0, %xmm1
movq	%rdx, %r8
xorq	%r11, %r8
vmovsd	(%rcx,%r8,8), %xmm0
vfmadd132sd	32(%r14,%rdx,8), %xmm1, %xmm0
movq	%rdx, %r8
xorq	%r15, %r8
vmovsd	(%rcx,%r8,8), %xmm1
vfmadd132sd	40(%r14,%rdx,8), %xmm0, %xmm1
movq	%rdx, %r8
xorq	%r10, %r8
vmovsd	(%rcx,%r8,8), %xmm2
vfmadd132sd	48(%r14,%rdx,8), %xmm1, %xmm2
movq	%rdx, %r8
xorq	%rbx, %r8
vmovsd	(%rcx,%r8,8), %xmm0
vfmadd132sd	56(%r14,%rdx,8), %xmm2, %xmm0
addq	$8, %rdx
addq	$-64, %rdi
cmpq	%rdx, %rsi
jne	LBB0_7
