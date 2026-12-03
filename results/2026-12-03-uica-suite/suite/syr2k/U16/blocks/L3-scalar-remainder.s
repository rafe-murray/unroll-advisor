vmulsd	-8000(%r12,%rdx), %xmm5, %xmm10
vmulsd	-8000(%r11,%rdx), %xmm5, %xmm11
vmulsd	(%rsi,%r15,8), %xmm11, %xmm11
vfmadd231sd	(%rbx,%r15,8), %xmm10, %xmm11
vaddsd	(%r10,%rcx,8), %xmm11, %xmm10
vmovsd	%xmm10, (%r10,%rcx,8)
vmulsd	(%r12,%rdx), %xmm5, %xmm10
vmulsd	(%r11,%rdx), %xmm5, %xmm11
vmulsd	(%rsi,%r15,8), %xmm11, %xmm11
vfmadd231sd	(%rbx,%r15,8), %xmm10, %xmm11
vaddsd	8(%r10,%rcx,8), %xmm11, %xmm10
vmovsd	%xmm10, 8(%r10,%rcx,8)
addq	$2, %rcx
addq	$16000, %rdx
cmpq	%rcx, %rdi
jne	LBB0_47
