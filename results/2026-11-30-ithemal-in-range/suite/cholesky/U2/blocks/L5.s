vmovsd	-8(%rcx,%r9,8), %xmm1
vmovapd	%xmm0, %xmm2
vfnmadd231sd	-8(%rdi,%r9,8), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	(%rcx,%r9,8), %xmm0
vfnmadd132sd	(%rdi,%r9,8), %xmm2, %xmm0
vmovsd	%xmm0, (%rdx,%r8,8)
addq	$2, %r9
cmpq	%r9, %r10
jne	LBB0_56
