vmovsd	(%rax,%rcx,8), %xmm1
vfmadd231sd	(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
incq	%rcx
cmpq	$2000, %rcx
jne	LBB0_6
