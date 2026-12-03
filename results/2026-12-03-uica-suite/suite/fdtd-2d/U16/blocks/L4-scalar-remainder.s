vmovsd	-8(%r11,%rax,8), %xmm4
vsubsd	-16(%r11,%rax,8), %xmm4, %xmm4
vfmadd213sd	(%rbx,%rax,8), %xmm0, %xmm4
vmovsd	%xmm4, (%rbx,%rax,8)
vmovsd	(%r11,%rax,8), %xmm4
vsubsd	-8(%r11,%rax,8), %xmm4, %xmm4
vfmadd213sd	8(%rbx,%rax,8), %xmm0, %xmm4
vmovsd	%xmm4, 8(%rbx,%rax,8)
vmovsd	8(%r11,%rax,8), %xmm4
vsubsd	(%r11,%rax,8), %xmm4, %xmm4
vfmadd213sd	16(%rbx,%rax,8), %xmm0, %xmm4
vmovsd	%xmm4, 16(%rbx,%rax,8)
vmovsd	16(%r11,%rax,8), %xmm4
vsubsd	8(%r11,%rax,8), %xmm4, %xmm4
vfmadd213sd	24(%rbx,%rax,8), %xmm0, %xmm4
vmovsd	%xmm4, 24(%rbx,%rax,8)
addq	$4, %rax
cmpq	$1200, %rax
jne	LBB0_33
