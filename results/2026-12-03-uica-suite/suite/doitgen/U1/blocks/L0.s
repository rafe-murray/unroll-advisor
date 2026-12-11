vmovsd	(%rcx,%r13,8), %xmm1
vfmadd231sd	(%rax), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%r15,8)
incq	%r13
addq	$1280, %rax
cmpq	%r13, %rdi
jne	LBB0_9
