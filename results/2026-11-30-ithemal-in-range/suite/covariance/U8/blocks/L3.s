vmovsd	(%rcx,%r9), %xmm2
vfmadd231sd	(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	9600(%rcx,%r9), %xmm2
vfmadd132sd	9600(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	19200(%rcx,%r9), %xmm1
vfmadd132sd	19200(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	28800(%rcx,%r9), %xmm2
vfmadd132sd	28800(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	38400(%rcx,%r9), %xmm1
vfmadd132sd	38400(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	48000(%rcx,%r9), %xmm2
vfmadd132sd	48000(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	57600(%rcx,%r9), %xmm3
vfmadd132sd	57600(%rdi,%r9), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%r8,8)
vmovsd	67200(%rcx,%r9), %xmm1
vfmadd132sd	67200(%rdi,%r9), %xmm3, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
addq	$76800, %r9
cmpq	$13440000, %r9
jne	LBB0_20
