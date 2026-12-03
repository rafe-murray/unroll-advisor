vmulsd	(%r11,%r13,8), %xmm0, %xmm7
vmovsd	(%r8), %xmm8
vfmadd213sd	(%r14,%rax,8), %xmm7, %xmm8
vmovsd	%xmm8, (%r14,%rax,8)
vmovsd	(%r15,%rax,8), %xmm7
vfmadd231sd	(%r8), %xmm7, %xmm6
addq	$1200, %rax
addq	$8, %r8
cmpq	%rax, %r12
jne	LBB0_22
