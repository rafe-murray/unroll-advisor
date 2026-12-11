vmovsd	(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd231sd	%xmm4, %xmm4, %xmm3
vmovsd	%xmm3, (%r12,%rax,8)
addq	$9600, %rdx
cmpq	$13440000, %rdx
jne	LBB0_14
