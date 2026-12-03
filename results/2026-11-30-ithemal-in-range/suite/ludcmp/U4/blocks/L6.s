vmovsd	-24(%rax,%r11,8), %xmm1
vmovsd	-16(%rax,%r11,8), %xmm2
vfnmadd231sd	(%r15), %xmm1, %xmm0
vfnmadd231sd	16000(%r15), %xmm2, %xmm0
vmovsd	-8(%rax,%r11,8), %xmm1
vfnmadd132sd	32000(%r15), %xmm0, %xmm1
vmovsd	(%rax,%r11,8), %xmm0
vfnmadd132sd	48000(%r15), %xmm1, %xmm0
addq	$4, %r11
addq	$64000, %r15
cmpq	%r11, %r14
jne	LBB0_64
