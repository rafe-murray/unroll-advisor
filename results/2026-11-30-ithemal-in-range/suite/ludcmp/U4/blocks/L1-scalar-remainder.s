vcvtsi2sd	%ecx, %xmm31, %xmm0
vdivsd	%xmm5, %xmm0, %xmm0
vaddsd	%xmm6, %xmm0, %xmm0
vmovsd	%xmm0, (%r15,%rax,8)
incq	%rax
decl	%ecx
cmpq	%rax, %rbx
jne	LBB0_24
