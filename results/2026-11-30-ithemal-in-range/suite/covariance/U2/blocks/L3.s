vmovsd	(%rcx,%r9), %xmm2
vmovdqa	%xmm1, %xmm3
vfmadd231sd	(%rdi,%r9), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%r8,8)
vmovsd	9600(%rcx,%r9), %xmm1
vfmadd132sd	9600(%rdi,%r9), %xmm3, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
addq	$19200, %r9
cmpq	$13440000, %r9
jne	LBB0_22
