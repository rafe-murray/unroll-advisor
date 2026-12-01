vmovsd	(%rdx,%r9,8), %xmm1
vmovsd	8(%rdx,%r9,8), %xmm2
vfnmadd231sd	8(%r14,%r9,8), %xmm1, %xmm0
vfnmadd231sd	16(%r14,%r9,8), %xmm2, %xmm0
vmovsd	16(%rdx,%r9,8), %xmm1
vfnmadd132sd	24(%r14,%r9,8), %xmm0, %xmm1
vmovsd	24(%rdx,%r9,8), %xmm0
vfnmadd132sd	32(%r14,%r9,8), %xmm1, %xmm0
vmovsd	32(%rdx,%r9,8), %xmm1
vfnmadd132sd	40(%r14,%r9,8), %xmm0, %xmm1
vmovsd	40(%rdx,%r9,8), %xmm0
vfnmadd132sd	48(%r14,%r9,8), %xmm1, %xmm0
vmovsd	48(%rdx,%r9,8), %xmm1
vfnmadd132sd	56(%r14,%r9,8), %xmm0, %xmm1
vmovsd	56(%rdx,%r9,8), %xmm0
vfnmadd132sd	64(%r14,%r9,8), %xmm1, %xmm0
addq	$8, %r9
cmpq	$1999, %r9
jne	LBB0_84
