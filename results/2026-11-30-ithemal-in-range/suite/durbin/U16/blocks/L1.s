vmovsd	(%rdi), %xmm1
vfmadd132sd	(%r14,%rdx,8), %xmm0, %xmm1
movq	%rdx, %r8
xorq	%r13, %r8
vmovsd	(%rcx,%r8,8), %xmm2
movq	%rdx, %r8
movabsq	$2305843009213693949, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm3
movq	%rdx, %r8
xorq	%rax, %r8
vmovsd	(%rcx,%r8,8), %xmm4
movq	%rdx, %r8
xorq	%r11, %r8
vmovsd	(%rcx,%r8,8), %xmm5
movq	%rdx, %r8
xorq	%r15, %r8
vmovsd	(%rcx,%r8,8), %xmm6
movq	%rdx, %r8
xorq	%r10, %r8
vmovsd	(%rcx,%r8,8), %xmm7
movq	%rdx, %r8
xorq	%rbx, %r8
vmovsd	(%rcx,%r8,8), %xmm8
movq	%rdx, %r8
xorq	%r12, %r8
vmovsd	(%rcx,%r8,8), %xmm9
movq	%rdx, %r8
movabsq	$2305843009213693942, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm10
movq	%rdx, %r8
movabsq	$2305843009213693941, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm11
movq	%rdx, %r8
movabsq	$2305843009213693940, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm12
movq	%rdx, %r8
movabsq	$2305843009213693939, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm13
movq	%rdx, %r8
movabsq	$2305843009213693938, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm14
movq	%rdx, %r8
movabsq	$2305843009213693937, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm15
movq	%rdx, %r8
movabsq	$2305843009213693936, %r9
xorq	%r9, %r8
vmovsd	(%rcx,%r8,8), %xmm0
vfmadd132sd	8(%r14,%rdx,8), %xmm1, %xmm2
vfmadd132sd	16(%r14,%rdx,8), %xmm2, %xmm3
vfmadd132sd	24(%r14,%rdx,8), %xmm3, %xmm4
vfmadd132sd	32(%r14,%rdx,8), %xmm4, %xmm5
vfmadd132sd	40(%r14,%rdx,8), %xmm5, %xmm6
vfmadd132sd	48(%r14,%rdx,8), %xmm6, %xmm7
vfmadd132sd	56(%r14,%rdx,8), %xmm7, %xmm8
vfmadd132sd	64(%r14,%rdx,8), %xmm8, %xmm9
vfmadd132sd	72(%r14,%rdx,8), %xmm9, %xmm10
vfmadd132sd	80(%r14,%rdx,8), %xmm10, %xmm11
vfmadd132sd	88(%r14,%rdx,8), %xmm11, %xmm12
vfmadd132sd	96(%r14,%rdx,8), %xmm12, %xmm13
vfmadd132sd	104(%r14,%rdx,8), %xmm13, %xmm14
vfmadd132sd	112(%r14,%rdx,8), %xmm14, %xmm15
vfmadd132sd	120(%r14,%rdx,8), %xmm15, %xmm0
addq	$16, %rdx
addq	$-128, %rdi
cmpq	%rdx, %rsi
jne	LBB0_7
