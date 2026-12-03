vmulsd	(%rcx,%rdx,8), %xmm0, %xmm2
vfmadd231sd	(%rbx,%rdx,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rdi,%rax,8)
incq	%rdx
cmpq	$2000, %rdx
jne	LBB0_24
