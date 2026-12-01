vmovsd	(%rcx,%r9), %xmm2
vfmadd132sd	(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	9600(%rcx,%r9), %xmm1
vfmadd132sd	9600(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	19200(%rcx,%r9), %xmm2
vfmadd132sd	19200(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	28800(%rcx,%r9), %xmm1
vfmadd132sd	28800(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	38400(%rcx,%r9), %xmm2
vfmadd132sd	38400(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	48000(%rcx,%r9), %xmm1
vfmadd132sd	48000(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	57600(%rcx,%r9), %xmm2
vfmadd132sd	57600(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	67200(%rcx,%r9), %xmm1
vfmadd132sd	67200(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
cmpq	$13363200, %r9
je	LBB0_23
vmovsd	76800(%rcx,%r9), %xmm2
vfmadd231sd	76800(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	86400(%rcx,%r9), %xmm2
vfmadd132sd	86400(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	96000(%rcx,%r9), %xmm1
vfmadd132sd	96000(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	105600(%rcx,%r9), %xmm2
vfmadd132sd	105600(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	115200(%rcx,%r9), %xmm1
vfmadd132sd	115200(%rdi,%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	124800(%rcx,%r9), %xmm2
vfmadd132sd	124800(%rdi,%r9), %xmm1, %xmm2
vmovsd	%xmm2, (%rdx,%r8,8)
vmovsd	134400(%rcx,%r9), %xmm3
vfmadd132sd	134400(%rdi,%r9), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%r8,8)
vmovsd	144000(%rcx,%r9), %xmm1
vfmadd132sd	144000(%rdi,%r9), %xmm3, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
addq	$153600, %r9
jmp	LBB0_21
