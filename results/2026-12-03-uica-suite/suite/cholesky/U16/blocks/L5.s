vmovsd	-120(%rdx,%r14,8), %xmm1
vfnmadd132sd	-120(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-112(%rdx,%r14,8), %xmm0
vfnmadd132sd	-112(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-104(%rdx,%r14,8), %xmm1
vfnmadd132sd	-104(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-96(%rdx,%r14,8), %xmm0
vfnmadd132sd	-96(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-88(%rdx,%r14,8), %xmm1
vfnmadd132sd	-88(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-80(%rdx,%r14,8), %xmm0
vfnmadd132sd	-80(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-72(%rdx,%r14,8), %xmm1
vfnmadd132sd	-72(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-64(%rdx,%r14,8), %xmm0
vfnmadd132sd	-64(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-56(%rdx,%r14,8), %xmm1
vfnmadd132sd	-56(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-48(%rdx,%r14,8), %xmm0
vfnmadd132sd	-48(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-40(%rdx,%r14,8), %xmm1
vfnmadd132sd	-40(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-32(%rdx,%r14,8), %xmm0
vfnmadd132sd	-32(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-24(%rdx,%r14,8), %xmm1
vfnmadd132sd	-24(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	-16(%rdx,%r14,8), %xmm0
vfnmadd132sd	-16(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
vmovsd	-8(%rdx,%r14,8), %xmm1
vfnmadd132sd	-8(%r10,%r14,8), %xmm0, %xmm1
vmovsd	%xmm1, (%rdi,%r11,8)
vmovsd	(%rdx,%r14,8), %xmm0
vfnmadd132sd	(%r10,%r14,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rdi,%r11,8)
addq	$16, %r14
cmpq	%r14, %r15
jne	LBB0_58
