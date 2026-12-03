vmovsd	-8(%rax,%r9,8), %xmm1
vmovsd	(%rax,%r9,8), %xmm2
vfnmadd231sd	(%r10), %xmm1, %xmm0
vfnmadd231sd	16000(%r10), %xmm2, %xmm0
addq	$2, %r9
addq	$32000, %r10
cmpq	%r9, %rdx
jne	LBB0_52
