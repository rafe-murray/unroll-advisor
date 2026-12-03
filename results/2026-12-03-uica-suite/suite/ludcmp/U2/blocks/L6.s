vmovsd	-8(%rax,%r9,8), %xmm1
vmovsd	(%rax,%r9,8), %xmm2
vfnmadd231sd	(%r11), %xmm1, %xmm0
vfnmadd231sd	16000(%r11), %xmm2, %xmm0
addq	$2, %r9
addq	$32000, %r11
cmpq	%r9, %r10
jne	LBB0_62
