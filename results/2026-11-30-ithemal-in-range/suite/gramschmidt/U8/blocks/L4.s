vmovsd	(%r8,%rcx), %xmm3
vfmadd231sd	-67200(%rdx,%rcx), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
vmovsd	9600(%r8,%rcx), %xmm3
vfmadd132sd	-57600(%rdx,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%rdi,8)
vmovsd	19200(%r8,%rcx), %xmm2
vfmadd132sd	-48000(%rdx,%rcx), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
vmovsd	28800(%r8,%rcx), %xmm3
vfmadd132sd	-38400(%rdx,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%rdi,8)
vmovsd	38400(%r8,%rcx), %xmm2
vfmadd132sd	-28800(%rdx,%rcx), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
vmovsd	48000(%r8,%rcx), %xmm3
vfmadd132sd	-19200(%rdx,%rcx), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%rdi,8)
vmovsd	57600(%r8,%rcx), %xmm4
vfmadd132sd	-9600(%rdx,%rcx), %xmm3, %xmm4
vmovsd	%xmm4, (%r11,%rdi,8)
vmovsd	67200(%r8,%rcx), %xmm2
vfmadd132sd	(%rdx,%rcx), %xmm4, %xmm2
vmovsd	%xmm2, (%r11,%rdi,8)
addq	$76800, %rcx
cmpq	$9600000, %rcx
jne	LBB0_18
