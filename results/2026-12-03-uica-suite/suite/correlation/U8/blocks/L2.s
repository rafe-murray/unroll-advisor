vmovsd	(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%r12,%rax,8)
vmovsd	9600(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%r12,%rax,8)
vmovsd	19200(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%r12,%rax,8)
vmovsd	28800(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%r12,%rax,8)
vmovsd	38400(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%r12,%rax,8)
vmovsd	48000(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%r12,%rax,8)
vmovsd	57600(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%r12,%rax,8)
vmovsd	67200(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%r12,%rax,8)
addq	$76800, %rdx
cmpq	$13440000, %rdx
jne	LBB0_11
