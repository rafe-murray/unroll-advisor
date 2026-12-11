vmulsd	(%rsi), %xmm0, %xmm2
vfmadd231sd	(%r9,%rdi,8), %xmm2, %xmm1
vmovsd	%xmm1, (%rbx,%rcx,8)
incq	%rdi
addq	$16000, %rsi
cmpq	$2000, %rdi
jne	LBB0_13
