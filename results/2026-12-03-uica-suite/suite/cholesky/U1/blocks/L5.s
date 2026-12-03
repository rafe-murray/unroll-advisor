vmovsd	(%rax,%r8,8), %xmm1
vfnmadd231sd	(%rdi,%r8,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rdx,8)
incq	%r8
cmpq	%r8, %rdx
jne	LBB0_59
