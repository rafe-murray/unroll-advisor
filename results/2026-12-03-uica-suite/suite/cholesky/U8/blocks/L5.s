vmovsd	-56(%rdx,%r14,8), %xmm1
vfnmadd231sd	-56(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-48(%rdx,%r14,8), %xmm1
vfnmadd132sd	-48(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-40(%rdx,%r14,8), %xmm0
vfnmadd132sd	-40(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-32(%rdx,%r14,8), %xmm1
vfnmadd132sd	-32(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-24(%rdx,%r14,8), %xmm0
vfnmadd132sd	-24(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-16(%rdx,%r14,8), %xmm1
vfnmadd132sd	-16(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-8(%rdx,%r14,8), %xmm2
vfnmadd132sd	-8(%r10,%r14,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdi,%r11,8)
vmovsd	(%rdx,%r14,8), %xmm0
vfnmadd132sd	(%r10,%r14,8), %xmm2, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
addq	$8, %r14
cmpq	%r14, %r15
jne	LBB0_58
