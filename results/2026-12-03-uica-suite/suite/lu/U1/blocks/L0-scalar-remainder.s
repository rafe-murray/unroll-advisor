vcvtsi2sd	%ecx, %xmm15, %xmm0
vdivsd	%xmm5, %xmm0, %xmm0
vaddsd	%xmm6, %xmm0, %xmm0
vmovsd	%xmm0, (%rbx,%rax,8)
incq	%rax
decl	%ecx
cmpq	%rax, %r14
jne	LBB0_13
