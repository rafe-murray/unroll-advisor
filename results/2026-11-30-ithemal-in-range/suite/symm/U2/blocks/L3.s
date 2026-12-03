vmulsd	(%r11,%r13,8), %xmm0, %xmm7
vmovsd	-8(%rcx,%rax,8), %xmm8
vfmadd213sd	(%r15,%rdx), %xmm7, %xmm8
vmovsd	%xmm8, (%r15,%rdx)
vmovsd	(%r14,%rdx), %xmm7
vmovdqa	%xmm6, %xmm8
vfmadd231sd	-8(%rcx,%rax,8), %xmm7, %xmm8
vmulsd	(%r11,%r13,8), %xmm0, %xmm6
vmovsd	(%rcx,%rax,8), %xmm7
vfmadd213sd	9600(%r15,%rdx), %xmm6, %xmm7
vmovsd	%xmm7, 9600(%r15,%rdx)
vmovsd	9600(%r14,%rdx), %xmm6
vfmadd132sd	(%rcx,%rax,8), %xmm8, %xmm6
addq	$2, %rax
addq	$19200, %rdx
cmpq	%rax, %r10
jne	LBB0_33
