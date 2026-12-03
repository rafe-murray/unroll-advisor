vcvtsi2sd	%ecx, %xmm12, %xmm0
vdivsd	%xmm5, %xmm0, %xmm0
vaddsd	%xmm6, %xmm0, %xmm0
vmovsd	%xmm0, (%r14,%rax,8)
incq	%rax
decl	%ecx
cmpq	%rax, %r9
jne	LBB0_24
