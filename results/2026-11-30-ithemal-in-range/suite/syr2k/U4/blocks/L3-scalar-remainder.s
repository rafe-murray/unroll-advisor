vmulsd	-8000(%r14,%r9), %xmm5, %xmm10
vmulsd	-8000(%r15,%r9), %xmm5, %xmm11
vmulsd	(%rcx,%rdx,8), %xmm11, %xmm11
vfmadd231sd	(%r8,%rdx,8), %xmm10, %xmm11
vaddsd	(%r10,%rsi,8), %xmm11, %xmm10
vmovsd	%xmm10, (%r10,%rsi,8)
vmulsd	(%r14,%r9), %xmm5, %xmm10
vmulsd	(%r15,%r9), %xmm5, %xmm11
vmulsd	(%rcx,%rdx,8), %xmm11, %xmm11
vfmadd231sd	(%r8,%rdx,8), %xmm10, %xmm11
vaddsd	8(%r10,%rsi,8), %xmm11, %xmm10
vmovsd	%xmm10, 8(%r10,%rsi,8)
addq	$2, %rsi
addq	$16000, %r9
cmpq	%rsi, %rdi
jne	LBB0_46
