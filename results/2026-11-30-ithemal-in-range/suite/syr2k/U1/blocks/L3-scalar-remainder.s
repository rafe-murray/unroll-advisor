vmulsd	-8000(%r12,%rdx), %xmm5, %xmm10
vmulsd	-8000(%rbx,%rdx), %xmm5, %xmm11
vmulsd	(%r11,%r14,8), %xmm11, %xmm11
vfmadd231sd	(%r10,%r14,8), %xmm10, %xmm11
vaddsd	(%rdi,%r9,8), %xmm11, %xmm10
vmovsd	%xmm10, (%rdi,%r9,8)
vmulsd	(%r12,%rdx), %xmm5, %xmm10
vmulsd	(%rbx,%rdx), %xmm5, %xmm11
vmulsd	(%r11,%r14,8), %xmm11, %xmm11
vfmadd231sd	(%r10,%r14,8), %xmm10, %xmm11
vaddsd	8(%rdi,%r9,8), %xmm11, %xmm10
vmovsd	%xmm10, 8(%rdi,%r9,8)
addq	$2, %r9
addq	$16000, %rdx
cmpq	%r9, %rsi
jne	LBB0_37
