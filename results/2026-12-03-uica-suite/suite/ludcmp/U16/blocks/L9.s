vmovsd	(%rdx,%r9,8), %xmm1
vmovsd	8(%rdx,%r9,8), %xmm2
vfnmadd132sd	8(%r15,%r9,8), %xmm0, %xmm1
vfnmadd231sd	16(%r15,%r9,8), %xmm2, %xmm1
vmovsd	16(%rdx,%r9,8), %xmm0
vfnmadd132sd	24(%r15,%r9,8), %xmm1, %xmm0
vmovsd	24(%rdx,%r9,8), %xmm1
vfnmadd132sd	32(%r15,%r9,8), %xmm0, %xmm1
vmovsd	32(%rdx,%r9,8), %xmm0
vfnmadd132sd	40(%r15,%r9,8), %xmm1, %xmm0
vmovsd	40(%rdx,%r9,8), %xmm1
vfnmadd132sd	48(%r15,%r9,8), %xmm0, %xmm1
vmovsd	48(%rdx,%r9,8), %xmm0
vfnmadd132sd	56(%r15,%r9,8), %xmm1, %xmm0
vmovsd	56(%rdx,%r9,8), %xmm1
vfnmadd132sd	64(%r15,%r9,8), %xmm0, %xmm1
vmovsd	64(%rdx,%r9,8), %xmm0
vfnmadd132sd	72(%r15,%r9,8), %xmm1, %xmm0
vmovsd	72(%rdx,%r9,8), %xmm1
vfnmadd132sd	80(%r15,%r9,8), %xmm0, %xmm1
vmovsd	80(%rdx,%r9,8), %xmm0
vfnmadd132sd	88(%r15,%r9,8), %xmm1, %xmm0
vmovsd	88(%rdx,%r9,8), %xmm1
vfnmadd132sd	96(%r15,%r9,8), %xmm0, %xmm1
vmovsd	96(%rdx,%r9,8), %xmm0
vfnmadd132sd	104(%r15,%r9,8), %xmm1, %xmm0
vmovsd	104(%rdx,%r9,8), %xmm1
vfnmadd132sd	112(%r15,%r9,8), %xmm0, %xmm1
vmovsd	112(%rdx,%r9,8), %xmm2
vfnmadd132sd	120(%r15,%r9,8), %xmm1, %xmm2
vmovsd	120(%rdx,%r9,8), %xmm0
vfnmadd132sd	128(%r15,%r9,8), %xmm2, %xmm0
addq	$16, %r9
cmpq	$1999, %r9
jne	LBB0_84
